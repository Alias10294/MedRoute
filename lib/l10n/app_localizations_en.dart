// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MedRoute Coursier';

  @override
  String get offlineBanner =>
      'Mode Hors-Ligne : Les saisies seront synchronisées automatiquement.';

  @override
  String syncInProgress(int count) {
    return 'Synchronisation en cours ($count en attente)...';
  }

  @override
  String get urgentBadge => 'COURSE URGENTE';

  @override
  String get checkInButton => 'POINTER MON ARRIVÉE';

  @override
  String get checkOutButton => 'VALIDER LE DÉPART';

  @override
  String get takeProofPhoto => 'PRENDRE PHOTO PREUVE (OBLIGATOIRE)';

  @override
  String get photoCaptured => 'Preuve photographique validée';

  @override
  String get cameraError =>
      'Impossible d\'accéder à la caméra. Vérifiez les permissions.';
}
