// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'MedRoute Coursier';

  @override
  String get loginCredentialsTab => 'Identifiants';

  @override
  String get loginPinTab => 'Code PIN';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get dashboardTitle => 'Feuille de route du jour';

  @override
  String get urgentDispatchBanner => 'COURSE URGENTE ASSIGNÉE';

  @override
  String get checkInButton => 'Pointer mon arrivée';

  @override
  String get checkOutButton => 'Pointer mon départ';

  @override
  String get takePhotoProof => 'Prendre photo des tubes / bons';

  @override
  String get offlineModeIndicator =>
      'Mode Hors-Ligne (Zone blanche) — Sauvegarde locale active';

  @override
  String pendingSyncCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes en attente d\'envoi',
      one: '1 étape en attente d\'envoi',
    );
    return '$_temp0';
  }
}
