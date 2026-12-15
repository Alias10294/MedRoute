import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/network/sync_queue_manager.dart';
import '../../../../core/utils/image_compressor.dart';
import '../../../../core/error/failures.dart';
import '../../data/repositories/tour_repository_impl.dart';
import '../../domain/entities/site_stop.dart';
import '../../domain/repositories/tour_repository.dart';

final tourRepositoryProvider = Provider<TourRepository>((ref) {
  final box = Hive.box<String>('daily_tour_box');
  final syncQueue = ref.read(syncQueueProvider.notifier);
  return TourRepositoryImpl(box, syncQueue);
});

final dailyStopsProvider =
    AsyncNotifierProvider<DailyStopsNotifier, List<SiteStop>>(
      DailyStopsNotifier.new,
    );

class DailyStopsNotifier extends AsyncNotifier<List<SiteStop>> {
  @override
  Future<List<SiteStop>> build() async {
    final repo = ref.read(tourRepositoryProvider);
    final result = await repo.getDailyStops('current_courier_id');
    return result.when(success: (stops) => stops, failure: (err) => throw err);
  }

  Future<Failure?> checkIn(String siteId) async {
    final repo = ref.read(tourRepositoryProvider);
    final res = await repo.checkInSite(siteId);
    return res.when(
      success: (_) {
        ref.invalidateSelf();
        return null;
      },
      failure: (failure) => failure,
    );
  }

  Future<Failure?> validateDeparture({
    required SiteStop stop,
    required File rawPhotoFile,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final targetPath =
        '${dir.path}/proof_${stop.id}_${DateTime.now().millisecondsSinceEpoch}.jpg';

    // Compression déportée sur un Isolate (ne bloque pas l'UI)
    final compressedFile = await ImageCompressor.compressFile(
      rawPhotoFile,
      targetPath,
    );

    final repo = ref.read(tourRepositoryProvider);
    final res = await repo.completeSitePickup(
      updatedStop: stop,
      compressedPhotoPath: compressedFile.path,
    );

    return res.when(
      success: (_) {
        ref.invalidateSelf();
        return null;
      },
      failure: (failure) => failure,
    );
  }
}

/// Sélecteur granulaire par ID de site pour limiter les rebuilds
final siteStopByIdProvider = Provider.family<AsyncValue<SiteStop?>, String>((
  ref,
  siteId,
) {
  return ref.watch(dailyStopsProvider).whenData((stops) {
    for (final stop in stops) {
      if (stop.id == siteId) return stop;
    }
    return null;
  });
});
