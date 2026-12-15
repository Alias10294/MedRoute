// Data Implementation (Offline-First)
import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/sync_queue_manager.dart';
import '../../domain/entities/site_stop.dart';
import '../../domain/repositories/tour_repository.dart';

class TourRepositoryImpl implements TourRepository {
  final Box<String> _localTourBox;
  final SyncQueueNotifier _syncQueue;

  TourRepositoryImpl(this._localTourBox, this._syncQueue);

  @override
  Future<Result<List<SiteStop>, Failure>> getDailyStops(
    String courierId,
  ) async {
    try {
      // Lecture immédiate depuis le cache local (fonctionne en zone blanche)
      final rawList =
          _localTourBox.values
              .map(
                (e) => SiteStop.fromJson(jsonDecode(e) as Map<String, dynamic>),
              )
              .toList()
            ..sort((a, b) {
              // Les courses urgentes remontent en priorité
              if (a.isUrgent != b.isUrgent) return a.isUrgent ? -1 : 1;
              return a.scheduledTime.compareTo(b.scheduledTime);
            });
      return Success(rawList);
    } catch (e) {
      return Error(Failure.localStorage(e.toString()));
    }
  }

  @override
  Future<Result<SiteStop, Failure>> checkInSite(String siteId) async {
    try {
      final raw = _localTourBox.get(siteId);
      if (raw == null) {
        return const Error(Failure.localStorage('Site introuvable'));
      }

      final current = SiteStop.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      if (current.status == SiteStatus.arrived) return Success(current);
      if (current.status != SiteStatus.pending) {
        return const Error(
          Failure.validation('Ce site ne peut plus être pointé.'),
        );
      }

      final updated = current.copyWith(
        status: SiteStatus.arrived,
        arrivalTimestamp: DateTime.now(),
      );

      await _localTourBox.put(siteId, jsonEncode(updated.toJson()));
      await _syncQueue.enqueueAction('SITE_CHECK_IN', updated.toJson());
      return Success(updated);
    } catch (e) {
      return Error(Failure.localStorage(e.toString()));
    }
  }

  @override
  Future<Result<SiteStop, Failure>> completeSitePickup({
    required SiteStop updatedStop,
    required String compressedPhotoPath,
  }) async {
    try {
      final raw = _localTourBox.get(updatedStop.id);
      if (raw == null) {
        return const Error(Failure.localStorage('Site introuvable'));
      }

      final current = SiteStop.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      if (current.status != SiteStatus.arrived) {
        return const Error(
          Failure.validation('Le site doit être pointé à l’arrivée.'),
        );
      }

      final finalized = updatedStop.copyWith(
        status: SiteStatus.completed,
        departureTimestamp: DateTime.now(),
        localPhotoPath: compressedPhotoPath,
      );

      await _localTourBox.put(finalized.id, jsonEncode(finalized.toJson()));
      await _syncQueue.enqueueAction(
        'SITE_COMPLETE_PICKUP',
        finalized.toJson(),
      );
      return Success(finalized);
    } catch (e) {
      return Error(Failure.localStorage(e.toString()));
    }
  }

  @override
  Stream<List<SiteStop>> watchUrgentStopsRealtime(String courierId) {
    // Branchement au flux Realtime Supabase / Appwrite
    return const Stream.empty();
  }
}
