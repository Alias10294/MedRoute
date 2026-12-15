import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final syncQueueProvider = StateNotifierProvider<SyncQueueNotifier, int>((ref) {
  return SyncQueueNotifier();
});

class SyncQueueNotifier extends StateNotifier<int> {
  static const String _queueBoxName = 'offline_sync_queue';
  late final Box<String> _box;
  late final Future<void> _ready;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  bool _isSyncing = false;

  SyncQueueNotifier({Stream<List<ConnectivityResult>>? connectivityChanges})
    : super(0) {
    _ready = _init(connectivityChanges ?? Connectivity().onConnectivityChanged);
  }

  Future<void> _init(
    Stream<List<ConnectivityResult>> connectivityChanges,
  ) async {
    _box = await Hive.openBox<String>(_queueBoxName);
    state = _box.length;

    _connectivitySub = connectivityChanges.listen((results) {
      final hasNetwork = results.any((r) => r != ConnectivityResult.none);
      if (hasNetwork) {
        processQueue();
      }
    });
  }

  /// Ajoute une action métier (arrivée, saisie tubes, départ) dans la file locale
  Future<void> enqueueAction(
    String actionType,
    Map<String, dynamic> payload,
  ) async {
    await _ready;
    final item = jsonEncode({
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'type': actionType,
      'payload': payload,
      'timestamp': DateTime.now().toIso8601String(),
    });
    await _box.add(item);
    state = _box.length;
    processQueue(); // Tente un envoi immédiat si réseau disponible
  }

  Future<void> processQueue() async {
    await _ready;
    if (_isSyncing || _box.isEmpty) return;
    _isSyncing = true;

    try {
      final keys = _box.keys.toList();
      for (final key in keys) {
        final rawItem = _box.get(key);
        if (rawItem == null) continue;

        // Appel au client Backend (Supabase/Appwrite) avec upload de la photo si présente
        final data = jsonDecode(rawItem) as Map<String, dynamic>;
        final success = await _pushToRemoteBackend(data);
        if (success) {
          await _box.delete(key);
          state = _box.length;
        } else {
          break; // Arrêt en cas de perte réseau en cours de sync
        }
      }
    } finally {
      _isSyncing = false;
    }
  }

  Future<bool> _pushToRemoteBackend(Map<String, dynamic> data) async {
    // Keep queued data until a real backend integration is configured.
    return false;
  }

  @override
  void dispose() {
    _connectivitySub?.cancel();
    super.dispose();
  }
}
