class AppConfig {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL', defaultValue: '');
  static const String supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: '');

  /// Active automatiquement le mode démonstration autonome si aucune URL Supabase n'est fournie
  static bool get isDemoMode => supabaseUrl.isEmpty || supabaseAnonKey.isEmpty;
}
