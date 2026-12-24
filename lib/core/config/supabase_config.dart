/// Supabase connection settings, injected at build/run time.
///
/// Only the project URL and the publishable (anon) key ever reach the
/// app, via the SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY dart-defines.
/// They are never hard-coded, and the service-role/secret key never
/// belongs in a client. Row level security is what protects the data.
///
/// Without both defines the app still launches and renders every
/// screen (for visual testing and guest browsing); auth actions then
/// report that the service is not configured yet.
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment('SUPABASE_URL');

  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  static bool get isConfigured => url.isNotEmpty && publishableKey.isNotEmpty;
}
