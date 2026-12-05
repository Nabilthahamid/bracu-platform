import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

const supportedLocales = [Locale('en'), Locale('bn')];

/// Holds the chosen language. Default is English.
class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('en');

  void setLanguage(String code) {
    final match = supportedLocales.where((l) => l.languageCode == code);
    if (match.isEmpty) return; // ignore unsupported codes
    state = match.first;
  }
}

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);
