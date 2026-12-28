import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/result.dart';
import '../../../offline_sync/data/models/sync_task_model.dart';
import '../../../offline_sync/data/services/sync_queue_worker.dart';
import '../../domain/entities/pickup_site.dart';
import '../../domain/services/route_progression.dart';

class TourneeRepositoryImpl {
  final SupabaseClient? _supabase;
  final Box<String> _cacheBox;
  final SyncQueueWorker _syncWorker;

  TourneeRepositoryImpl(this._supabase, this._cacheBox, this._syncWorker);

  Future<List<PickupSite>> loadDailyTournee(String courierId) async {
    if (AppConfig.isDemoMode || _supabase == null) {
      final cached = _readCachedSites(courierId);
      if (cached.isNotEmpty) {
        final restored = enforceSequentialSiteAccess(cached);
        await _saveSitesToCache(courierId, restored);
        return restored;
      }
      final demoSites = _buildDemoSites();
      await _saveSitesToCache(courierId, demoSites);
      return demoSites;
    }

    try {
      final rows = await _supabase
          .from('pickup_sites')
          .select()
          .eq('courier_id', courierId)
          .order('scheduled_time', ascending: true);

      final remoteSites = rows
          .map((json) => PickupSite.fromJson(json))
          .toList();
      final localSites = {
        for (final site in _readCachedSites(courierId)) site.id: site,
      };
      final sites = enforceSequentialSiteAccess([
        for (final remoteSite in remoteSites)
          _mergeLocalProgress(remoteSite, localSites[remoteSite.id]),
      ]);
      await _saveSitesToCache(courierId, sites);
      return sites;
    } catch (_) {
      final cached = enforceSequentialSiteAccess(_readCachedSites(courierId));
      await _saveSitesToCache(courierId, cached);
      return cached;
    }
  }

  PickupSite _mergeLocalProgress(PickupSite remoteSite, PickupSite? localSite) {
    if (localSite == null || remoteSite.status == SiteStatus.completed) {
      return remoteSite;
    }
    if (localSite.status == SiteStatus.completed ||
        (localSite.status == SiteStatus.inProgress &&
            (remoteSite.status == SiteStatus.locked ||
                remoteSite.status == SiteStatus.pending ||
                remoteSite.status == SiteStatus.delayed)) ||
        (remoteSite.status == SiteStatus.locked &&
            localSite.status == SiteStatus.pending)) {
      return localSite;
    }
    return remoteSite;
  }

  Stream<List<PickupSite>> watchUrgentSites(String courierId) {
    if (AppConfig.isDemoMode || _supabase == null) {
      return const Stream.empty();
    }
    return _supabase
        .from('pickup_sites')
        .stream(primaryKey: ['id'])
        .eq('courier_id', courierId)
        .map(
          (rows) => rows
              .map((json) => PickupSite.fromJson(json))
              .where(
                (site) => site.isUrgent && site.status != SiteStatus.completed,
              )
              .toList(),
        );
  }

  Future<Result<PickupSite, AppFailure>> checkInSite({
    required PickupSite site,
    double? latitude,
    double? longitude,
  }) async {
    if (site.status != SiteStatus.pending &&
        site.status != SiteStatus.delayed) {
      return const Failure(InvalidSiteStateFailure());
    }

    try {
      final now = DateTime.now().toUtc();
      final updated = site.copyWith(
        status: SiteStatus.inProgress,
        arrivalTimestamp: now,
        arrivalLatitude: latitude,
        arrivalLongitude: longitude,
      );
      await _cacheBox.put('site_${site.id}', jsonEncode(updated.toJson()));

      await _syncWorker.enqueueTask(
        SyncTaskModel(
          taskId: const Uuid().v4(),
          actionType: SyncActionType.siteArrival,
          siteId: site.id,
          createdAt: now,
          payload: {
            'site_id': site.id,
            'arrival_at': now.toIso8601String(),
            if (latitude != null) 'arrival_lat': latitude,
            if (longitude != null) 'arrival_lng': longitude,
          },
        ),
      );
      return Success(updated);
    } catch (_) {
      return const Failure(LocalStorageFailure());
    }
  }

  Future<Result<PickupSite, AppFailure>> completeSiteStop({
    required PickupSite site,
    required Map<String, int> tubes,
    Map<String, String> compressedPhotoPaths = const {},
    String? incidentReport,
  }) async {
    if (compressedPhotoPaths.length > maxProofPhotosPerSite) {
      return const Failure(
        CameraFailure('Un maximum de 6 photos est autorisé par site.'),
      );
    }
    if (site.status != SiteStatus.inProgress) {
      return const Failure(InvalidSiteStateFailure());
    }

    try {
      final now = DateTime.now().toUtc();
      final updatedSite = site.copyWith(
        status: SiteStatus.completed,
        departureTimestamp: now,
        collectedTubes: tubes,
        localPhotoPath: compressedPhotoPaths.isEmpty
            ? null
            : compressedPhotoPaths.values.first,
        incidentReport: incidentReport,
      );

      await _cacheBox.put('site_${site.id}', jsonEncode(updatedSite.toJson()));

      await _syncWorker.enqueueTask(
        SyncTaskModel(
          taskId: const Uuid().v4(),
          actionType: SyncActionType.siteCompletion,
          siteId: site.id,
          localPhotoPaths: compressedPhotoPaths,
          createdAt: now,
          payload: {
            'site_id': site.id,
            'arrival_at': site.arrivalTimestamp?.toIso8601String(),
            'departure_at': now.toIso8601String(),
            'collected_tubes': tubes,
            'incident_report': incidentReport,
          },
        ),
      );

      return Success(updatedSite);
    } catch (_) {
      return const Failure(LocalStorageFailure());
    }
  }

  Future<void> _saveSitesToCache(
    String courierId,
    List<PickupSite> sites,
  ) async {
    final siteIds = sites.map((site) => site.id).toSet();
    for (final key in _cacheBox.keys.toList()) {
      final cacheKey = key.toString();
      if (!cacheKey.startsWith('site_owner_')) continue;
      final siteId = cacheKey.substring('site_owner_'.length);
      if (_cacheBox.get(cacheKey) == courierId && !siteIds.contains(siteId)) {
        await _cacheBox.delete('site_$siteId');
        await _cacheBox.delete(cacheKey);
      }
    }

    for (final site in sites) {
      await _cacheBox.put('site_${site.id}', jsonEncode(site.toJson()));
      await _cacheBox.put('site_owner_${site.id}', courierId);
    }
  }

  List<PickupSite> _readCachedSites(String courierId) {
    final sites = <PickupSite>[];
    for (final key in _cacheBox.keys) {
      final cacheKey = key.toString();
      if (!cacheKey.startsWith('site_') || cacheKey.startsWith('site_owner_')) {
        continue;
      }
      final siteId = cacheKey.substring('site_'.length);
      if (_cacheBox.get('site_owner_$siteId') != courierId) continue;

      final raw = _cacheBox.get(key);
      if (raw != null) {
        sites.add(PickupSite.fromJson(jsonDecode(raw) as Map<String, dynamic>));
      }
    }
    sites.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    return sites;
  }

  List<PickupSite> _buildDemoSites() {
    final today = DateTime.now();
    return [
      PickupSite(
        id: 'site-101',
        tourneeId: 'tour-nord-a',
        siteCode: 'CAB-LILAS-01',
        name: 'Cabinet Médical Les Lilas',
        address: '14 Rue des Lilas, 59300 Valenciennes',
        latitude: 50.3571,
        longitude: 3.5234,
        accessInstructions:
            'Sonner à l’interphone 12B • Récupérer la mallette au 2e étage (Infirmière chef).',
        scheduledTime: DateTime(today.year, today.month, today.day, 8, 30),
        cutOffTime: DateTime(today.year, today.month, today.day, 10, 30),
        isPhotoRequired: false,
        status: SiteStatus.pending,
      ),
      PickupSite(
        id: 'site-102',
        tourneeId: 'tour-nord-a',
        siteCode: 'CLIN-VAUBAN-02',
        name: 'Polyclinique Vauban - Service Pré-Analytique',
        address: '10 Avenue Vauban, 59300 Valenciennes',
        latitude: 50.3612,
        longitude: 3.5198,
        accessInstructions:
            'Accès sous-sol Niveau -1 (Zone blanche) • Code sas : 4589# • Bon de prescription obligatoire.',
        scheduledTime: DateTime(today.year, today.month, today.day, 9, 15),
        cutOffTime: DateTime(today.year, today.month, today.day, 11, 0),
        isPhotoRequired: true,
        status: SiteStatus.locked,
      ),
      PickupSite(
        id: 'site-103',
        tourneeId: 'tour-nord-a',
        siteCode: 'EHPAD-CHENES-03',
        name: 'EHPAD Résidence Les Chênes',
        address: '42 Route de Famars, 59300 Famars',
        latitude: 50.3189,
        longitude: 3.5172,
        accessInstructions:
            'Boîte isothermique à l’accueil infirmier • Vérifier température sonde.',
        scheduledTime: DateTime(today.year, today.month, today.day, 10, 0),
        cutOffTime: DateTime(today.year, today.month, today.day, 12, 0),
        isPhotoRequired: false,
        status: SiteStatus.locked,
      ),
    ];
  }
}
