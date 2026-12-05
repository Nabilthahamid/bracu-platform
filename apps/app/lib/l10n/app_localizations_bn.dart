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

  @override
  String get signIn => 'সাইন ইন';

  @override
  String get createAccount => 'অ্যাকাউন্ট খুলুন';

  @override
  String get emailLabel => 'BRACU ইমেইল';

  @override
  String get passwordLabel => 'পাসওয়ার্ড';

  @override
  String get fullNameLabel => 'পূর্ণ নাম';

  @override
  String get passwordHelp =>
      'কমপক্ষে ১০ অক্ষর, তাতে একটি বড় হাতের অক্ষর, একটি ছোট হাতের অক্ষর ও একটি সংখ্যা থাকতে হবে।';

  @override
  String get switchToCreate => 'নতুন? অ্যাকাউন্ট খুলুন';

  @override
  String get switchToSignIn => 'আগে থেকেই অ্যাকাউন্ট আছে? সাইন ইন করুন';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get accountTitle => 'আমার অ্যাকাউন্ট';

  @override
  String signedInAs(String email) {
    return '$email হিসেবে সাইন ইন করা আছে';
  }

  @override
  String get emailNotConfirmedYet =>
      'আপনার ইমেইল এখনো নিশ্চিত করা হয়নি। আমরা যে লিংক পাঠিয়েছি সেটি খুলুন।';

  @override
  String get checkEmailNotice =>
      'অ্যাকাউন্ট খোলা হয়েছে। আপনার ইমেইলে একটি নিশ্চিতকরণ লিংক পাঠিয়েছি। লিংকটি খুলে তারপর সাইন ইন করুন।';

  @override
  String get errEmailInvalid => 'সঠিক ইমেইল ঠিকানা দিন।';

  @override
  String get errNotBracu =>
      'আপনার BRACU ইমেইল ব্যবহার করুন (যেটি @g.bracu.ac.bd দিয়ে শেষ হয়)।';

  @override
  String get errPasswordWeak =>
      'পাসওয়ার্ড দুর্বল। কমপক্ষে ১০ অক্ষর দিন, সঙ্গে বড় হাতের অক্ষর, ছোট হাতের অক্ষর ও সংখ্যা রাখুন।';

  @override
  String get errNameRequired => 'আপনার পূর্ণ নাম লিখুন।';

  @override
  String get errInvalidCredentials => 'ইমেইল বা পাসওয়ার্ড ভুল।';

  @override
  String get errEmailNotConfirmed =>
      'আগে ইমেইল নিশ্চিত করুন। আমরা যে লিংক পাঠিয়েছি সেটি খুলুন।';

  @override
  String get errEmailTaken => 'এই ইমেইল দিয়ে আগেই অ্যাকাউন্ট খোলা হয়েছে।';

  @override
  String get errNetwork =>
      'সার্ভারের সঙ্গে যোগাযোগ করা যাচ্ছে না। ইন্টারনেট দেখে আবার চেষ্টা করুন।';

  @override
  String get errUnknown => 'কিছু একটা ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get homeSignIn => 'সাইন ইন';

  @override
  String get homeMyAccount => 'আমার অ্যাকাউন্ট';
}
