import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:medroute/core/error/app_failure.dart';
import 'package:medroute/core/error/result.dart';
import 'package:medroute/features/auth/domain/entities/courier_profile.dart';
import 'package:medroute/features/auth/domain/repositories/auth_repository.dart';
import 'package:medroute/features/auth/presentation/providers/auth_provider.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  test('Does not lock the session while the camera is open', () async {
    final repository = _MockAuthRepository();
    const profile = CourierProfile(
      id: 'courier-1',
      fullName: 'Test Courier',
      email: 'courier@example.com',
      phone: '0000000000',
      role: UserRole.courier,
      isActive: true,
      hasPinConfigured: true,
    );

    when(
      () => repository.restoreSession(),
    ).thenAnswer((_) async => const Success<CourierProfile?, AppFailure>(null));
    when(
      () => repository.signInWithCredentials(
        email: 'courier@example.com',
        password: 'password',
      ),
    ).thenAnswer(
      (_) async => const Success<CourierProfile, AppFailure>(profile),
    );
    when(
      () => repository.watchAccountActiveStatus(profile.id),
    ).thenAnswer((_) => Stream<bool>.value(true));

    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);

    final notifier = container.read(authStateProvider.notifier);
    await notifier.loginWithCredentials(
      email: 'courier@example.com',
      password: 'password',
    );
    expect(container.read(authStateProvider).isAuthenticated, isTrue);

    notifier.beginCameraCapture();
    notifier.lockScreen();
    expect(container.read(authStateProvider).isAuthenticated, isTrue);

    notifier.endCameraCapture();
    notifier.lockScreen();
    expect(container.read(authStateProvider).isAuthenticated, isFalse);
  });
}
