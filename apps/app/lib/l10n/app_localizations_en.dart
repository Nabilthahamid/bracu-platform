// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BRACU Alumni & Student Platform';

  @override
  String get homeWelcome => 'Welcome';

  @override
  String get homeTagline => 'Connect students, alumni and OCSAR in one place.';

  @override
  String get homeSignedOut =>
      'You are signed out. Sign-in is coming in the next phase.';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBangla => 'বাংলা';
}
