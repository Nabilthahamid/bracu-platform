/// Public configuration, read from --dart-define. Only the URL and the
/// publishable key belong here. Never the service_role key or any secret.
class ConfigError extends Error {
  ConfigError(this.message);
  final String message;

  @override
  String toString() => 'ConfigError: $message';
}

class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabasePublishableKey,
  });

  final String supabaseUrl;
  final String supabasePublishableKey;

  static const _url = String.fromEnvironment('SUPABASE_URL');
  static const _key = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  /// Reads the compile-time values. Throws [ConfigError] if any is missing.
  factory AppConfig.fromEnvironment() =>
      AppConfig.validated(url: _url, key: _key);

  /// Separate from [fromEnvironment] so it can be tested.
  factory AppConfig.validated({required String url, required String key}) {
    final missing = <String>[
      if (url.trim().isEmpty) 'SUPABASE_URL',
      if (key.trim().isEmpty) 'SUPABASE_PUBLISHABLE_KEY',
    ];
    if (missing.isNotEmpty) {
      throw ConfigError(
        'Missing ${missing.join(' and ')}. Run with '
        '--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...',
      );
    }
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      throw ConfigError('SUPABASE_URL is not a valid URL.');
    }
    if (key.trim().startsWith('sb_secret_')) {
      throw ConfigError(
        'A secret key was given. Use the publishable key only.',
      );
    }
    return AppConfig(
      supabaseUrl: url.trim(),
      supabasePublishableKey: key.trim(),
    );
  }
}
