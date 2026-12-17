// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MedRoute Courier';

  @override
  String get loginCredentialsTab => 'Credentials';

  @override
  String get loginPinTab => 'Quick PIN';

  @override
  String get loginButton => 'Sign In';

  @override
  String get dashboardTitle => 'Daily Route Sheet';

  @override
  String get urgentDispatchBanner => 'URGENT PICKUP ASSIGNED';

  @override
  String get checkInButton => 'Check-in Arrival';

  @override
  String get checkOutButton => 'Check-out Departure';

  @override
  String get takePhotoProof => 'Capture Tubes / Prescription Photo';

  @override
  String get offlineModeIndicator =>
      'Offline Mode — Local encrypted storage active';

  @override
  String pendingSyncCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops pending sync',
      one: '1 stop pending sync',
    );
    return '$_temp0';
  }
}
