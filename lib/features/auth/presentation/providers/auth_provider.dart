import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/network/supabase_client.dart';
import '../../../../core/storage/encrypted_hive_box.dart';
import '../../data/datasources/auth_local_ds.dart';
import '../../data/datasources/auth_remote_ds.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/courier_profile.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthState {
  final CourierProfile? activeCourier;
  final CourierProfile? rememberedCourierForPin;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.activeCourier,
    this.rememberedCourierForPin,
    this.isLoading = false,
    this.errorMessage,
  });

  bool get isAuthenticated => activeCourier != null && activeCourier!.isActive && activeCourier!.isCourier;

  AuthState copyWith({
    CourierProfile? activeCourier,
    bool clearActiveCourier = false,
    CourierProfile? rememberedCourierForPin,
    bool clearRemembered = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      activeCourier: clearActiveCourier ? null : (activeCourier ?? this.activeCourier),
      rememberedCourierForPin:
          clearRemembered ? null : (rememberedCourierForPin ?? this.rememberedCourierForPin),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authBox = Hive.box<String>(EncryptedStorageService.authBoxName);
  return AuthRepositoryImpl(
    remoteDs: createAuthRemoteDataSource(SupabaseGateway.clientOrNull),
    localDs: AuthLocalDataSource(authBox: authBox),
  );
});

class AuthNotifier extends Notifier<AuthState> {
  StreamSubscription<bool>? _revocationSubscription;
  bool _cameraCaptureInProgress = false;

  @override
  AuthState build() {
    ref.onDispose(() => _revocationSubscription?.cancel());
    Future.microtask(_loadRememberedProfile);
    return const AuthState();
  }

  Future<void> _loadRememberedProfile() async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.restoreSession();
    result.when(
      success: (profile) {
        if (profile != null && profile.hasPinConfigured) {
          state = state.copyWith(rememberedCourierForPin: profile);
        }
      },
      failure: (_) {},
    );
  }

  void _listenToAccountRevocation(String courierId) {
    _revocationSubscription?.cancel();
    final repo = ref.read(authRepositoryProvider);
    _revocationSubscription = repo.watchAccountActiveStatus(courierId).listen((isActive) {
      if (!isActive && state.isAuthenticated) {
        state = state.copyWith(
          clearActiveCourier: true,
          clearRemembered: true,
          errorMessage: 'Session révoquée : votre compte a été désactivé par l’administrateur.',
        );
      }
    });
  }

  Future<bool> loginWithCredentials({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.signInWithCredentials(email: email, password: password);

    return result.when(
      success: (profile) {
        state = state.copyWith(
          activeCourier: profile,
          rememberedCourierForPin: profile.hasPinConfigured ? profile : null,
          isLoading: false,
          clearError: true,
        );
        _listenToAccountRevocation(profile.id);
        return true;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
        return false;
      },
    );
  }

  Future<bool> loginWithPin(String pin) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.signInWithPin(pin: pin);

    return result.when(
      success: (profile) {
        state = state.copyWith(
          activeCourier: profile,
          rememberedCourierForPin: profile,
          isLoading: false,
          clearError: true,
        );
        _listenToAccountRevocation(profile.id);
        return true;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
        return false;
      },
    );
  }

  Future<String?> updateCourierPin(String newPin) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.configurePin(newPin: newPin);
    return result.when(
      success: (updatedProfile) {
        state = state.copyWith(
          activeCourier: updatedProfile,
          rememberedCourierForPin: updatedProfile,
        );
        return null;
      },
      failure: (failure) => failure.message,
    );
  }

  /// Verrouille l'écran tout en conservant l'accès rapide par code PIN
  void lockScreen() {
    if (_cameraCaptureInProgress) return;
    _revocationSubscription?.cancel();
    final current = state.activeCourier;
    state = state.copyWith(
      clearActiveCourier: true,
      rememberedCourierForPin: (current != null && current.hasPinConfigured) ? current : null,
      clearError: true,
    );
  }

  void beginCameraCapture() {
    _cameraCaptureInProgress = true;
  }

  void endCameraCapture() {
    _cameraCaptureInProgress = false;
  }

  Future<void> logoutCompletely() async {
    _revocationSubscription?.cancel();
    final repo = ref.read(authRepositoryProvider);
    await repo.signOut();
    state = const AuthState();
  }
}

final authStateProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
