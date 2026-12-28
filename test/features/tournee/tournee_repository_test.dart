import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:medroute/core/error/app_failure.dart';
import 'package:medroute/features/offline_sync/data/models/sync_task_model.dart';
import 'package:medroute/features/offline_sync/data/services/sync_queue_worker.dart';
import 'package:medroute/features/tournee/data/repositories/tournee_repository_impl.dart';
import 'package:medroute/features/tournee/domain/entities/pickup_site.dart';

class _MockSyncQueueWorker extends Mock implements SyncQueueWorker {}

class _FakeSyncTaskModel extends Fake implements SyncTaskModel {}

void main() {
  late Directory tempDir;
  late Box<String> cacheBox;
  late TourneeRepositoryImpl repository;
  late _MockSyncQueueWorker syncWorker;

  setUpAll(() {
    registerFallbackValue(_FakeSyncTaskModel());
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('medroute_tournee_test_');
    Hive.init(tempDir.path);
    cacheBox = await Hive.openBox<String>('tournee_test_cache');
    syncWorker = _MockSyncQueueWorker();
    repository = TourneeRepositoryImpl(null, cacheBox, syncWorker);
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

  test('rejects more than six proof photos for a site', () async {
    final site = _site(
      'in-progress-site',
    ).copyWith(status: SiteStatus.inProgress);

    final result = await repository.completeSiteStop(
      site: site,
      tubes: {},
      compressedPhotoPaths: {
        for (var index = 0; index < 7; index++) 'tube-$index': 'photo-$index',
      },
    );

    expect(result.isFailure, isTrue);
    result.when(
      success: (_) => fail('A site cannot have more than six proof photos'),
      failure: (error) => expect(error, isA<CameraFailure>()),
    );
    expect(cacheBox.containsKey('site_${site.id}'), isFalse);
  });

  test('queues six proof photos with their tube types', () async {
    when(() => syncWorker.enqueueTask(any())).thenAnswer((_) async {});
    final site = _site(
      'in-progress-site',
    ).copyWith(status: SiteStatus.inProgress);
    final photos = {
      for (var index = 0; index < maxProofPhotosPerSite; index++)
        'tube-$index': 'photo-$index.jpg',
    };

    final result = await repository.completeSiteStop(
      site: site,
      tubes: {},
      compressedPhotoPaths: photos,
    );

    expect(result.isSuccess, isTrue);
    final task =
        verify(() => syncWorker.enqueueTask(captureAny())).captured.single
            as SyncTaskModel;
    expect(task.localPhotoPaths, photos);
  });

  test('restores access to the next site after reloading the route', () async {
    final completedSite = _site(
      'completed-site',
    ).copyWith(status: SiteStatus.completed);
    final nextSite = _site('next-site').copyWith(
      status: SiteStatus.pending,
      scheduledTime: DateTime.utc(2026, 12, 17, 9, 30),
    );
    final laterSite = _site('later-site').copyWith(
      status: SiteStatus.pending,
      scheduledTime: DateTime.utc(2026, 12, 17, 10, 30),
    );
    for (final site in [completedSite, nextSite, laterSite]) {
      await cacheBox.put('site_${site.id}', jsonEncode(site.toJson()));
      await cacheBox.put('site_owner_${site.id}', 'courier-a');
    }

    final restored = await repository.loadDailyTournee('courier-a');

    expect(restored.first.status, SiteStatus.completed);
    expect(restored[1].status, SiteStatus.pending);
    expect(restored[2].status, SiteStatus.locked);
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
