import 'dart:ui';

import 'package:bracu_platform/core/locale/locale_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('defaults to English, switches to Bangla, ignores unknown codes', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(localeProvider), const Locale('en'));
    c.read(localeProvider.notifier).setLanguage('bn');
    expect(c.read(localeProvider), const Locale('bn'));
    c.read(localeProvider.notifier).setLanguage('fr');
    expect(c.read(localeProvider), const Locale('bn'));
  });
}
