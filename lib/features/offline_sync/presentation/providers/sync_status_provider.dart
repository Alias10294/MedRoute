import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/sync_queue_worker.dart';

final pendingSyncCountProvider = StreamProvider<int>((ref) async* {
  final worker = ref.watch(syncQueueWorkerProvider);
  yield worker.pendingCount;
  yield* worker.pendingCountStream;
});

final syncErrorProvider = StreamProvider<String?>((ref) {
  final worker = ref.watch(syncQueueWorkerProvider);
  return worker.syncErrorStream;
});
