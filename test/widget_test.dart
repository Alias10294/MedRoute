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

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  testWidgets(
    'Affiche l’écran de connexion MedRoute avec bascule Identifiants / PIN',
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
      expect(find.text('Identifiants'), findsOneWidget);
      expect(find.text('Code PIN Rapide'), findsOneWidget);
      expect(find.text('Se connecter'), findsOneWidget);
    },
  );
}
