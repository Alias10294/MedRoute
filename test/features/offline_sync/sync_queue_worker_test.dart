import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:medroute/features/offline_sync/data/models/sync_task_model.dart';
import 'package:medroute/features/offline_sync/data/services/sync_queue_worker.dart';

class _MockConnectivity extends Mock implements Connectivity {}

class _MockStringBox extends Mock implements Box<String> {}

void main() {
  late _MockConnectivity connectivity;
  late _MockStringBox queueBox;
  late Map<String, String> queuedTasks;
  late List<ConnectivityResult> connectivityResults;
  late String? taskToEnqueueOnDelete;
  late SyncQueueWorker worker;

  setUp(() {
    connectivity = _MockConnectivity();
    queueBox = _MockStringBox();
    queuedTasks = {};
    connectivityResults = [ConnectivityResult.none];
    taskToEnqueueOnDelete = null;

    when(() => queueBox.keys).thenAnswer((_) => queuedTasks.keys);
    when(() => queueBox.length).thenAnswer((_) => queuedTasks.length);
    when(() => queueBox.isEmpty).thenAnswer((_) => queuedTasks.isEmpty);
    when(() => queueBox.isNotEmpty).thenAnswer((_) => queuedTasks.isNotEmpty);
    when(() => queueBox.get(any())).thenAnswer(
      (invocation) =>
          queuedTasks[invocation.positionalArguments.first as String],
    );
    when(() => queueBox.put(any(), any())).thenAnswer((invocation) async {
      queuedTasks[invocation.positionalArguments[0] as String] =
          invocation.positionalArguments[1] as String;
    });
    when(() => queueBox.delete(any())).thenAnswer((invocation) async {
      queuedTasks.remove(invocation.positionalArguments.first as String);
      final taskId = taskToEnqueueOnDelete;
      if (taskId != null) {
        taskToEnqueueOnDelete = null;
        queuedTasks[taskId] = jsonEncode(_task(taskId).toJson());
      }
    });
    when(
      () => connectivity.checkConnectivity(),
    ).thenAnswer((_) async => connectivityResults);

    worker = SyncQueueWorker(
      queueBox: queueBox,
      supabase: null,
      connectivity: connectivity,
    );
  });

  tearDown(() {
    worker.dispose();
  });

  test('retains a queued task while offline', () async {
    final task = _task('offline-task');

    await worker.enqueueTask(task);

    expect(queuedTasks, contains('offline-task'));
    expect(worker.pendingCount, 1);
  });

  test('serializes proof photo paths by tube type', () {
    final task = SyncTaskModel(
      taskId: 'photos-task',
      actionType: SyncActionType.siteCompletion,
      siteId: 'site-1',
      payload: {'site_id': 'site-1'},
      localPhotoPaths: const {
        'edta': 'proofs/edta.jpg',
        'serum': 'proofs/serum.jpg',
      },
      createdAt: DateTime.utc(2026, 12, 17),
    );

    final restored = SyncTaskModel.fromJson(task.toJson());

    expect(restored.localPhotoPaths, task.localPhotoPaths);
  });

  test(
    'processes queued tasks when connectivity returns in demo mode',
    () async {
      final task = _task('online-task');
      queuedTasks[task.taskId] = jsonEncode(task.toJson());
      connectivityResults = [ConnectivityResult.wifi];

      await worker.processQueue();

      expect(queuedTasks, isEmpty);
    },
  );

  test('drains tasks enqueued while a batch is syncing', () async {
    final task = _task('first-task');
    queuedTasks[task.taskId] = jsonEncode(task.toJson());
    taskToEnqueueOnDelete = 'arrived-during-sync';
    connectivityResults = [ConnectivityResult.wifi];

    await worker.processQueue();

    expect(queuedTasks, isEmpty);
  });

  test(
    'keeps malformed queue data and reports a synchronization error',
    () async {
      queuedTasks['malformed-task'] = '{invalid';
      connectivityResults = [ConnectivityResult.wifi];
      final errors = <String?>[];
      final subscription = worker.syncErrorStream.listen(errors.add);

      await worker.processQueue();
      await Future<void>.delayed(Duration.zero);

      expect(queuedTasks, contains('malformed-task'));
      expect(worker.lastSyncError, contains('Échec de synchronisation'));
      expect(errors, contains(worker.lastSyncError));
      await subscription.cancel();
    },
  );
}

SyncTaskModel _task(String taskId) {
  return SyncTaskModel(
    taskId: taskId,
    actionType: SyncActionType.siteArrival,
    siteId: 'site-1',
    payload: {'site_id': 'site-1'},
    createdAt: DateTime.utc(2026, 12, 17),
  );
}
