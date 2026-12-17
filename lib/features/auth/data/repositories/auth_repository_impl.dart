import '../../../../core/error/app_failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/courier_profile.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_ds.dart';
import '../datasources/auth_remote_ds.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDs;
  final AuthLocalDataSource _localDs;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDs,
    required AuthLocalDataSource localDs,
  })  : _remoteDs = remoteDs,
        _localDs = localDs;

  Result<CourierProfile, AppFailure> _validateCourierAccess(
    CourierProfile profile,
  ) {
    if (!profile.isCourier) {
      return const Failure(UnauthorizedRoleFailure());
    }
    if (!profile.isActive) {
      return const Failure(AccountRevokedFailure());
    }
    return Success(profile);
  }

  @override
  Future<Result<CourierProfile, AppFailure>> signInWithCredentials({
    required String email,
    required String password,
  }) async {
    try {
      final model = await _remoteDs.signInWithEmailAndPassword(email, password);
      var hasPin = await _localDs.hasPinConfigured();

      // En mode démonstration, initialise le code PIN par défaut 2580 pour faciliter les tests
      if (!hasPin && model.id == 'courier-001') {
        await _localDs.savePin(pin: '2580', courierId: model.id);
        hasPin = true;
      }

      final profile = model.toEntity(hasPinConfigured: hasPin);
      final accessValidation = _validateCourierAccess(profile);
      if (accessValidation.isFailure) {
        await _remoteDs.signOut();
        return accessValidation;
      }

      await _localDs.saveCachedProfile(model);
      return Success(profile);
    } on AppFailure catch (failure) {
      return Failure(failure);
    } catch (_) {
      return const Failure(AuthFailure('Impossible de joindre le serveur d’authentification.'));
    }
  }

  @override
  Future<Result<CourierProfile, AppFailure>> signInWithPin({
    required String pin,
  }) async {
    final cachedModel = _localDs.getCachedProfile();
    if (cachedModel == null) {
      return const Failure(PinNotConfiguredFailure());
    }

    final hasPin = await _localDs.hasPinConfigured();
    if (!hasPin) {
      return const Failure(PinNotConfiguredFailure());
    }

    final isPinValid = await _localDs.verifyPin(pin: pin, courierId: cachedModel.id);
    if (!isPinValid) {
      return const Failure(AuthFailure('Code PIN invalide.'));
    }

    // Tente de rafraîchir le statut actif auprès du backend (tolérant au hors-ligne)
    var currentModel = cachedModel;
    try {
      final remoteProfile = await _remoteDs.fetchProfileById(cachedModel.id);
      if (remoteProfile != null) {
        currentModel = remoteProfile;
        await _localDs.saveCachedProfile(remoteProfile);
      }
    } catch (_) {
      // Hors-ligne (zone blanche) : on s'appuie sur le profil chiffré localement
    }

    final profile = currentModel.toEntity(hasPinConfigured: true);
    final accessValidation = _validateCourierAccess(profile);
    if (accessValidation.isFailure) {
      await _localDs.clearSession();
      return accessValidation;
    }

    return Success(profile);
  }

  @override
  Future<Result<CourierProfile, AppFailure>> configurePin({
    required String newPin,
  }) async {
    final cachedModel = _localDs.getCachedProfile();
    if (cachedModel == null) {
      return const Failure(AuthFailure('Aucune session coursier active.'));
    }
    if (newPin.length != 4 || int.tryParse(newPin) == null) {
      return const Failure(AuthFailure('Le code PIN doit contenir exactement 4 chiffres.'));
    }

    try {
      await _localDs.savePin(pin: newPin, courierId: cachedModel.id);
      return Success(cachedModel.toEntity(hasPinConfigured: true));
    } catch (_) {
      return const Failure(LocalStorageFailure());
    }
  }

  @override
  Future<Result<CourierProfile?, AppFailure>> restoreSession() async {
    final cachedModel = _localDs.getCachedProfile();
    if (cachedModel == null) {
      return const Success(null);
    }

    // Pré-remplit le profil connu en cache local (permet l'affichage du nom sur l'écran PIN)
    // mais exige un déverrouillage PIN ou identifiants au démarrage pour la sécurité santé
    final hasPin = await _localDs.hasPinConfigured();
    return Success(cachedModel.toEntity(hasPinConfigured: hasPin));
  }

  @override
  Stream<bool> watchAccountActiveStatus(String courierId) {
    return _remoteDs.watchAccountActiveStatus(courierId);
  }

  @override
  Future<void> signOut() async {
    try {
      await _remoteDs.signOut();
    } finally {
      await _localDs.clearSession();
    }
  }
}
