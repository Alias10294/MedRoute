import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/app_config.dart';

class SupabaseGateway {
  static Future<void> initializeIfConfigured() async {
    if (!AppConfig.isDemoMode) {
      await Supabase.initialize(
        url: AppConfig.supabaseUrl,
        publishableKey: AppConfig.supabaseAnonKey,
      );
    }
  }

  static SupabaseClient? get clientOrNull =>
      AppConfig.isDemoMode ? null : Supabase.instance.client;
}
