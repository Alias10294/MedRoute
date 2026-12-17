sealed class AppFailure {
  final String message;
  const AppFailure(this.message);
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure([
    super.message =
        'Connexion réseau indisponible. Les données sont sauvegardées localement.',
  ]);
}

final class AuthFailure extends AppFailure {
  const AuthFailure([
    super.message = 'Identifiant, mot de passe ou code PIN incorrect.',
  ]);
}

final class AccountRevokedFailure extends AppFailure {
  const AccountRevokedFailure([
    super.message =
        'Votre compte coursier a été suspendu par l’administrateur. Contactez la régulation.',
  ]);
}

final class UnauthorizedRoleFailure extends AppFailure {
  const UnauthorizedRoleFailure([
    super.message =
        'Accès refusé : cet espace mobile est strictement réservé aux coursiers habilités.',
  ]);
}

final class PinNotConfiguredFailure extends AppFailure {
  const PinNotConfiguredFailure([
    super.message =
        'Aucun code PIN enregistré sur cet appareil. Connectez-vous d’abord avec vos identifiants.',
  ]);
}

final class CameraFailure extends AppFailure {
  const CameraFailure([
    super.message =
        'Impossible d’accéder à la caméra ou de traiter la preuve photographique.',
  ]);
}

final class LocalStorageFailure extends AppFailure {
  const LocalStorageFailure([
    super.message = 'Erreur d’écriture dans le coffre-fort local chiffré.',
  ]);
}

final class InvalidSiteStateFailure extends AppFailure {
  const InvalidSiteStateFailure([
    super.message =
        'Cette opération n’est pas autorisée pour le statut actuel du site.',
  ]);
}
