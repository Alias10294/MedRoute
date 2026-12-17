import '../../../../core/error/app_failure.dart';
import '../../../../core/error/result.dart';
import '../entities/courier_profile.dart';

abstract interface class AuthRepository {
  /// Connexion par identifiant professionnel / mot de passe (Section 2.A.1)
  Future<Result<CourierProfile, AppFailure>> signInWithCredentials({
    required String email,
    required String password,
  });

  /// Déverrouillage rapide par code PIN à 4 chiffres sur le terrain (Section 2.A.1)
  Future<Result<CourierProfile, AppFailure>> signInWithPin({
    required String pin,
  });

  /// Définit ou modifie le code PIN local sécurisé du coursier
  Future<Result<CourierProfile, AppFailure>> configurePin({
    required String newPin,
  });

  /// Restaure la session courante (y compris en mode hors-ligne via le cache chiffré)
  Future<Result<CourierProfile?, AppFailure>> restoreSession();

  /// Surveille en temps réel la révocation/suspension du compte par l'administrateur
  Stream<bool> watchAccountActiveStatus(String courierId);

  /// Déconnexion sécurisée
  Future<void> signOut();
}
