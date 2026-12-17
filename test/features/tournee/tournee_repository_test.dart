import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:medroute/core/error/app_failure.dart';
import 'package:medroute/features/offline_sync/data/services/sync_queue_worker.dart';
import 'package:medroute/features/tournee/data/repositories/tournee_repository_impl.dart';
import 'package:medroute/features/tournee/domain/entities/pickup_site.dart';

class _MockSyncQueueWorker extends Mock implements SyncQueueWorker {}

void main() {
  late Directory tempDir;
  late Box<String> cacheBox;
  late TourneeRepositoryImpl repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('medroute_tournee_test_');
    Hive.init(tempDir.path);
    cacheBox = await Hive.openBox<String>('tournee_test_cache');
    repository = TourneeRepositoryImpl(null, cacheBox, _MockSyncQueueWorker());
  });

  tearDown(() async {
    await cacheBox.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('does not expose one courier cached sites to another courier', () async {
    final privateSite = _site('courier-a-private-site');
    await cacheBox.put(
      'site_${privateSite.id}',
      jsonEncode(privateSite.toJson()),
    );
    await cacheBox.put('site_owner_${privateSite.id}', 'courier-a');

    final courierASites = await repository.loadDailyTournee('courier-a');
    final courierBSites = await repository.loadDailyTournee('courier-b');

    expect(courierASites.map((site) => site.id), contains(privateSite.id));
    expect(
      courierBSites.map((site) => site.id),
      isNot(contains(privateSite.id)),
    );
  });

  test('rejects check-in for a completed site', () async {
    final site = _site('completed-site').copyWith(status: SiteStatus.completed);

    final result = await repository.checkInSite(site: site);

    expect(result.isFailure, isTrue);
    result.when(
      success: (_) => fail('A completed site cannot be checked in again'),
      failure: (error) => expect(error, isA<InvalidSiteStateFailure>()),
    );
    expect(cacheBox.containsKey('site_${site.id}'), isFalse);
  });

  test('rejects completion before check-in', () async {
    final site = _site('pending-site');

    final result = await repository.completeSiteStop(site: site, tubes: {});

    expect(result.isFailure, isTrue);
    result.when(
      success: (_) => fail('A pending site cannot be completed before arrival'),
      failure: (error) => expect(error, isA<InvalidSiteStateFailure>()),
    );
  });
}

PickupSite _site(String id) {
  return PickupSite(
    id: id,
    tourneeId: 'route-1',
    siteCode: 'CAB-01',
    name: 'Cabinet médical',
    address: '1 rue du Test',
    latitude: 50.1,
    longitude: 3.2,
    scheduledTime: DateTime.utc(2026, 12, 17, 8, 30),
    cutOffTime: DateTime.utc(2026, 12, 17, 10, 30),
  );
}
