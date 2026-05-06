class AppEnv {
  AppEnv._();

  static const String appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');
  static const String appName = String.fromEnvironment('APP_NAME', defaultValue: 'TiffinMate Provider');
  static const String appVersion = String.fromEnvironment('APP_VERSION', defaultValue: '1.0.0');
  
  static const bool isMockMode = true;

  // Supabase (Unused for now)
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  
  static bool get isSupabaseConfigured => supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
