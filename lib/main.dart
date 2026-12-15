import 'package:material_ui/material_ui.dart';
import 'package:medroute/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation du stockage local Offline-First
  await Hive.initFlutter();
  await Hive.openBox<String>('daily_tour_box');

  runApp(const ProviderScope(child: MedRouteCourierApp()));
}

class MedRouteCourierApp extends ConsumerWidget {
  const MedRouteCourierApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'MedRoute Coursier',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.highContrastLight,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
