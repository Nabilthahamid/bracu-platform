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

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get emailLabel => 'BRACU email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get passwordHelp =>
      'At least 10 characters with a capital letter, a small letter and a number.';

  @override
  String get switchToCreate => 'New here? Create an account';

  @override
  String get switchToSignIn => 'Already have an account? Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get accountTitle => 'My account';

  @override
  String signedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get emailNotConfirmedYet =>
      'Your email is not confirmed yet. Open the link we sent you.';

  @override
  String get checkEmailNotice =>
      'Account created. We sent a confirmation link to your email. Open it, then sign in.';

  @override
  String get errEmailInvalid => 'Enter a valid email address.';

  @override
  String get errNotBracu => 'Use your BRACU email (ending in @g.bracu.ac.bd).';

  @override
  String get errPasswordWeak =>
      'Password is too weak. Use at least 10 characters with a capital letter, a small letter and a number.';

  @override
  String get errNameRequired => 'Enter your full name.';

  @override
  String get errInvalidCredentials => 'Email or password is wrong.';

  @override
  String get errEmailNotConfirmed =>
      'Confirm your email first. Open the link we sent you.';

  @override
  String get errEmailTaken => 'An account with this email already exists.';

  @override
  String get errNetwork =>
      'Cannot reach the server. Check your connection and try again.';

  @override
  String get errUnknown => 'Something went wrong. Please try again.';

  @override
  String get homeSignIn => 'Sign in';

  @override
  String get homeMyAccount => 'My account';
}
