import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/network/supabase_client.dart';
import '../../../../core/storage/encrypted_hive_box.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../offline_sync/data/services/sync_queue_worker.dart';
import '../../data/repositories/tournee_repository_impl.dart';
import '../../domain/entities/pickup_site.dart';
import '../../domain/entities/tube_type.dart';

final tourneeRepositoryProvider = Provider<TourneeRepositoryImpl>((ref) {
  return TourneeRepositoryImpl(
    SupabaseGateway.clientOrNull,
    Hive.box<String>(EncryptedStorageService.tourneeBoxName),
    ref.watch(syncQueueWorkerProvider),
  );
});

final tubeCatalogProvider = Provider<List<TubeType>>((ref) {
  return const [
    TubeType(
      id: 'edta',
      label: 'Tube EDTA (Violet)',
      capColorHex: '#7B1FA2',
      storageTemp: 'Ambiance (15-25°C)',
      displayOrder: 1,
    ),
    TubeType(
      id: 'sec',
      label: 'Tube Sec (Rouge)',
      capColorHex: '#D32F2F',
      storageTemp: 'Ambiance (15-25°C)',
      displayOrder: 2,
    ),
    TubeType(
      id: 'citrate',
      label: 'Tube Citraté (Bleu)',
      capColorHex: '#1976D2',
      storageTemp: 'Ambiance — Délai strict < 4h',
      displayOrder: 3,
    ),
    TubeType(
      id: 'urine',
      label: 'Flacon Urines / Stérile',
      capColorHex: '#FBC02D',
      storageTemp: 'Réfrigéré (2-8°C)',
      displayOrder: 4,
    ),
  ];
});

class TourneeNotifier extends Notifier<List<PickupSite>> {
  StreamSubscription<List<PickupSite>>? _urgentSubscription;
  String? _activeCourierId;

  @override
  List<PickupSite> build() {
    final courier = ref.watch(
      authStateProvider.select((authState) => authState.activeCourier),
    );
    _urgentSubscription?.cancel();
    _urgentSubscription = null;
    _activeCourierId = courier?.id;
    ref.onDispose(() => _urgentSubscription?.cancel());

    if (courier != null) {
      Future.microtask(() => _loadTourneeAndWatchUrgentSites(courier.id));
    }
    return [];
  }

  Future<void> _loadTourneeAndWatchUrgentSites(String courierId) async {
    await loadTournee(courierId);
    if (_activeCourierId != courierId) return;

    final repo = ref.read(tourneeRepositoryProvider);
    _urgentSubscription = repo
        .watchUrgentSites(courierId)
        .listen(_mergeUrgentSites);
  }

  Future<void> loadTournee(String courierId) async {
    final repo = ref.read(tourneeRepositoryProvider);
    final sites = await repo.loadDailyTournee(courierId);
    if (_activeCourierId != courierId) return;
    state = sites;
  }

  void _mergeUrgentSites(List<PickupSite> urgentSites) {
    final completedUrgentSites = state.where(
      (site) => site.isUrgent && site.status == SiteStatus.completed,
    );
    final regularSites = state.where((site) => !site.isUrgent);
    final urgentById = {
      for (final site in urgentSites)
        if (site.isUrgent && site.status != SiteStatus.completed) site.id: site,
      for (final site in completedUrgentSites) site.id: site,
    };
    final orderedUrgentSites = urgentById.values.toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));

    state = [...orderedUrgentSites, ...regularSites];
  }

  void updateSite(PickupSite updatedSite) {
    state = [
      for (final site in state)
        if (site.id == updatedSite.id) updatedSite else site,
    ];
  }

  void markSiteCompleted(PickupSite completedSite) {
    final updatedList = <PickupSite>[];
    bool unlockNext = false;

    for (final site in state) {
      if (site.id == completedSite.id) {
        updatedList.add(completedSite);
        if (!completedSite.isUrgent) {
          unlockNext = true;
        }
      } else if (unlockNext && site.status == SiteStatus.locked) {
        updatedList.add(site.copyWith(status: SiteStatus.pending));
        unlockNext = false;
      } else {
        updatedList.add(site);
      }
    }
    state = updatedList;
  }

  /// Injecte une course urgente (temps réel admin ou bouton démo)
  void injectUrgentSite(PickupSite urgentSite) {
    if (state.any((s) => s.id == urgentSite.id)) return;
    state = [urgentSite, ...state];
  }
}

final tourneeProvider = NotifierProvider<TourneeNotifier, List<PickupSite>>(
  TourneeNotifier.new,
);

/// Provider.family : isole les reconstructions UI au seul site affiché (Section 5.2)
final siteByIdProvider = Provider.family<PickupSite?, String>((ref, siteId) {
  final sites = ref.watch(tourneeProvider);
  for (final s in sites) {
    if (s.id == siteId) return s;
  }
  return null;
});
