import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:medroute/core/error/app_failure.dart';
import 'package:medroute/core/error/result.dart';
import 'package:medroute/features/auth/domain/entities/courier_profile.dart';
import 'package:medroute/features/auth/domain/repositories/auth_repository.dart';
import 'package:medroute/features/auth/presentation/providers/auth_provider.dart';
import 'package:medroute/features/auth/presentation/screens/login_screen.dart';
import 'package:medroute/features/tournee/domain/entities/pickup_site.dart';
import 'package:medroute/features/tournee/presentation/widgets/site_step_card.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  testWidgets(
    'N’affiche pas l’option PIN avant une connexion préalable',
    (tester) async {
      final authRepository = _MockAuthRepository();
      when(() => authRepository.restoreSession()).thenAnswer(
        (_) async => const Success<CourierProfile?, AppFailure>(null),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [authRepositoryProvider.overrideWithValue(authRepository)],
          child: const MaterialApp(home: LoginScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('MedRoute Coursier'), findsOneWidget);
      expect(find.text('Identifiants'), findsNothing);
      expect(find.text('Code PIN Rapide'), findsNothing);
      expect(find.text('Email professionnel'), findsOneWidget);
      expect(find.text('Se connecter'), findsOneWidget);
    },
  );

  testWidgets('La carte de site tient sur un écran étroit sans débordement', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [
              SiteStepCard(
                stepNumber: 1,
                site: PickupSite(
                  id: 'site-1',
                  tourneeId: 'route-1',
                  siteCode: 'SITE-1',
                  name: 'Cabinet Médical Les Lilas',
                  address: '14 Rue des Lilas, 59300 Valenciennes',
                  latitude: 50.3,
                  longitude: 3.5,
                  scheduledTime: DateTime(2026, 12, 28, 8, 30),
                  cutOffTime: DateTime(2026, 12, 28, 10, 30),
                  status: SiteStatus.pending,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
