import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/network/supabase_client.dart';
import '../../../../core/storage/encrypted_hive_box.dart';
import '../models/sync_task_model.dart';

final syncQueueWorkerProvider = Provider<SyncQueueWorker>((ref) {
  final worker = SyncQueueWorker(
    queueBox: Hive.box<String>(EncryptedStorageService.syncQueueBoxName),
    supabase: SupabaseGateway.clientOrNull,
  );
  worker.startListening();
  ref.onDispose(worker.dispose);
  return worker;
});

class SyncQueueWorker {
  final Box<String> queueBox;
  final SupabaseClient? supabase;
  final Connectivity _connectivity;
  final StreamController<int> _pendingCountController =
      StreamController<int>.broadcast();
  final StreamController<String?> _syncErrorController =
      StreamController<String?>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  bool _isSyncing = false;
  String? _lastSyncError;

  SyncQueueWorker({
    required this.queueBox,
    required this.supabase,
    Connectivity? connectivity,
  }) : _connectivity = connectivity ?? Connectivity();

  Stream<int> get pendingCountStream => _pendingCountController.stream;
  Stream<String?> get syncErrorStream => Stream<String?>.multi((controller) {
    controller.add(_lastSyncError);
    final subscription = _syncErrorController.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = subscription.cancel;
  }, isBroadcast: true);
  String? get lastSyncError => _lastSyncError;
  int get pendingCount => queueBox.length;

  void startListening() {
    _connectivitySub ??= _connectivity.onConnectivityChanged.listen((results) {
      final hasConnection = results.any((r) => r != ConnectivityResult.none);
      if (hasConnection) processQueue();
    }, onError: (Object error, StackTrace stackTrace) => _setSyncError());
    unawaited(processQueue());
  }

  Future<void> enqueueTask(SyncTaskModel task) async {
    await queueBox.put(task.taskId, jsonEncode(task.toJson()));
    _pendingCountController.add(queueBox.length);
    await processQueue();
  }

  Future<void> processQueue() async {
    if (_isSyncing || queueBox.isEmpty) return;

    var continueAfterBatch = false;
    _isSyncing = true;
    try {
      final connectivity = await _connectivity.checkConnectivity();
      final isOnline = connectivity.any((r) => r != ConnectivityResult.none);
      if (!isOnline) return;

      final keys = queueBox.keys.toList();
      for (final key in keys) {
        final raw = queueBox.get(key);
        if (raw == null) continue;

        final task = SyncTaskModel.fromJson(
          jsonDecode(raw) as Map<String, dynamic>,
        );

        if (AppConfig.isDemoMode || supabase == null) {
          // Simulation d'envoi réseau en mode démonstration
          await Future<void>.delayed(const Duration(milliseconds: 250));
          await queueBox.delete(key);
          _pendingCountController.add(queueBox.length);
          continue;
        }

        final uploadedPhotoUrls = <String, String>{};
        var photoIndex = 0;
        if (task.localPhotoPath != null) {
          uploadedPhotoUrls['legacy'] = await _uploadPhoto(
            task: task,
            path: task.localPhotoPath!,
            photoIndex: photoIndex++,
          );
        }
        for (final entry in task.localPhotoPaths.entries) {
          uploadedPhotoUrls[entry.key] = await _uploadPhoto(
            task: task,
            path: entry.value,
            photoIndex: photoIndex++,
          );
        }

        final body = {
          'id': task.taskId,
          ...task.payload,
          if (uploadedPhotoUrls.isNotEmpty) ...{
            'photo_urls': uploadedPhotoUrls,
            'photo_url': uploadedPhotoUrls.values.first,
          },
        };

        try {
          await supabase!.from('pickup_logs').insert(body);
        } on PostgrestException catch (error) {
          if (error.code != '23505') rethrow;
        }
        await queueBox.delete(key);
        _pendingCountController.add(queueBox.length);
      }
      _clearSyncError();
      continueAfterBatch = queueBox.isNotEmpty;
    } catch (_) {
      _setSyncError();
    } finally {
      _isSyncing = false;
      if (continueAfterBatch) await processQueue();
    }
  }

  Future<String> _uploadPhoto({
    required SyncTaskModel task,
    required String path,
    required int photoIndex,
  }) async {
    final file = File(path);
    if (!await file.exists()) {
      throw const FileSystemException(
        'Preuve photographique locale introuvable.',
      );
    }
    final storagePath =
        'proofs/${task.siteId}/${task.taskId}/photo-$photoIndex.jpg';
    await supabase!.storage
        .from('biological-proofs')
        .upload(
          storagePath,
          file,
          fileOptions: const FileOptions(upsert: true),
        );
    return supabase!.storage
        .from('biological-proofs')
        .getPublicUrl(storagePath);
  }

  void _setSyncError() {
    _lastSyncError =
        'Échec de synchronisation. Les données restent conservées localement.';
    if (!_syncErrorController.isClosed) {
      _syncErrorController.add(_lastSyncError);
    }
  }

  void _clearSyncError() {
    if (_lastSyncError == null) return;
    _lastSyncError = null;
    if (!_syncErrorController.isClosed) _syncErrorController.add(null);
  }

  void dispose() {
    _connectivitySub?.cancel();
    _pendingCountController.close();
    _syncErrorController.close();
  }
}
