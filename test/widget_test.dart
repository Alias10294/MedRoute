import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medroute/core/network/sync_queue_manager.dart';
import 'package:medroute/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDirectory;

  setUpAll(() async {
    tempDirectory = await Directory.systemTemp.createTemp('medroute_test_');
    Hive.init(tempDirectory.path);
    await Hive.openBox<String>('daily_tour_box');
    await Hive.openBox<String>('offline_sync_queue');
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDirectory.delete(recursive: true);
  });

  testWidgets('shows an empty courier route when no stops are stored', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [syncQueueProvider.overrideWith((ref) => _FakeSyncQueue())],
        child: const MedRouteCourierApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Aucun site programmé pour aujourd\'hui.'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox());
  });
}

class _FakeSyncQueue extends SyncQueueNotifier {
  _FakeSyncQueue()
    : super(
        connectivityChanges: const Stream<List<ConnectivityResult>>.empty(),
      );
}
