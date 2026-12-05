import 'package:bracu_platform/core/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.validated', () {
    test('accepts a url and publishable key', () {
      final c = AppConfig.validated(
        url: 'http://127.0.0.1:54321',
        key: 'sb_publishable_fake',
      );
      expect(c.supabaseUrl, 'http://127.0.0.1:54321');
      expect(c.supabasePublishableKey, 'sb_publishable_fake');
    });

    test('fails loudly when the url is missing', () {
      expect(
        () => AppConfig.validated(url: '', key: 'k'),
        throwsA(
          isA<ConfigError>().having(
            (e) => e.message,
            'message',
            contains('SUPABASE_URL'),
          ),
        ),
      );
    });

    test('fails loudly when the key is missing', () {
      expect(
        () => AppConfig.validated(url: 'http://x.test', key: '  '),
        throwsA(
          isA<ConfigError>().having(
            (e) => e.message,
            'message',
            contains('SUPABASE_PUBLISHABLE_KEY'),
          ),
        ),
      );
    });

    test('names both when both are missing', () {
      expect(
        () => AppConfig.validated(url: '', key: ''),
        throwsA(
          isA<ConfigError>().having(
            (e) => e.message,
            'message',
            contains('and'),
          ),
        ),
      );
    });

    test('rejects a malformed url', () {
      expect(
        () => AppConfig.validated(url: 'not a url', key: 'k'),
        throwsA(isA<ConfigError>()),
      );
    });

    test('rejects a secret key', () {
      expect(
        () => AppConfig.validated(url: 'http://x.test', key: 'sb_secret_abc'),
        throwsA(isA<ConfigError>()),
      );
    });

    test('fromEnvironment fails when no --dart-define is given', () {
      expect(AppConfig.fromEnvironment, throwsA(isA<ConfigError>()));
    });
  });
}
