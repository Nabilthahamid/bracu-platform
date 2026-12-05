// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle =>
      'ব্র্যাক ইউনিভার্সিটি অ্যালামনাই ও স্টুডেন্ট প্ল্যাটফর্ম';

  @override
  String get homeWelcome => 'স্বাগতম';

  @override
  String get homeTagline =>
      'শিক্ষার্থী, প্রাক্তন শিক্ষার্থী ও OCSAR এক জায়গায়।';

  @override
  String get homeSignedOut =>
      'আপনি এখন সাইন-ইন করা নেই। সাইন-ইন সুবিধা পরের ধাপে আসছে।';

  @override
  String get languageLabel => 'ভাষা';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBangla => 'বাংলা';
}
