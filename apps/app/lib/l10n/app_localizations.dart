import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'BRACU Alumni & Student Platform'**
  String get appTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get homeWelcome;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'Connect students, alumni and OCSAR in one place.'**
  String get homeTagline;

  /// No description provided for @homeSignedOut.
  ///
  /// In en, this message translates to:
  /// **'You are signed out. Sign-in is coming in the next phase.'**
  String get homeSignedOut;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'BRACU email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @passwordHelp.
  ///
  /// In en, this message translates to:
  /// **'At least 10 characters with a capital letter, a small letter and a number.'**
  String get passwordHelp;

  /// No description provided for @switchToCreate.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get switchToCreate;

  /// No description provided for @switchToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get switchToSignIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get accountTitle;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String signedInAs(String email);

  /// No description provided for @emailNotConfirmedYet.
  ///
  /// In en, this message translates to:
  /// **'Your email is not confirmed yet. Open the link we sent you.'**
  String get emailNotConfirmedYet;

  /// No description provided for @checkEmailNotice.
  ///
  /// In en, this message translates to:
  /// **'Account created. We sent a confirmation link to your email. Open it, then sign in.'**
  String get checkEmailNotice;

  /// No description provided for @errEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get errEmailInvalid;

  /// No description provided for @errNotBracu.
  ///
  /// In en, this message translates to:
  /// **'Use your BRACU email (ending in @g.bracu.ac.bd).'**
  String get errNotBracu;

  /// No description provided for @errPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak. Use at least 10 characters with a capital letter, a small letter and a number.'**
  String get errPasswordWeak;

  /// No description provided for @errNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get errNameRequired;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is wrong.'**
  String get errInvalidCredentials;

  /// No description provided for @errEmailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email first. Open the link we sent you.'**
  String get errEmailNotConfirmed;

  /// No description provided for @errEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get errEmailTaken;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server. Check your connection and try again.'**
  String get errNetwork;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errUnknown;

  /// No description provided for @homeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get homeSignIn;

  /// No description provided for @homeMyAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get homeMyAccount;

  /// No description provided for @hubProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get hubProfile;

  /// No description provided for @hubProfileSub.
  ///
  /// In en, this message translates to:
  /// **'Headline, education, work and skills'**
  String get hubProfileSub;

  /// No description provided for @hubPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and consents'**
  String get hubPrivacy;

  /// No description provided for @hubPrivacySub.
  ///
  /// In en, this message translates to:
  /// **'Choose what we may do with your data'**
  String get hubPrivacySub;

  /// No description provided for @hubVerify.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get hubVerify;

  /// No description provided for @hubVerifySub.
  ///
  /// In en, this message translates to:
  /// **'Your status and alumni record claim'**
  String get hubVerifySub;

  /// No description provided for @hubStaffQueue.
  ///
  /// In en, this message translates to:
  /// **'Verification queue'**
  String get hubStaffQueue;

  /// No description provided for @hubStaffQueueSub.
  ///
  /// In en, this message translates to:
  /// **'Staff only: approve or reject'**
  String get hubStaffQueueSub;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @headlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get headlineLabel;

  /// No description provided for @bioLabel.
  ///
  /// In en, this message translates to:
  /// **'About me'**
  String get bioLabel;

  /// No description provided for @batchYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch / graduation year'**
  String get batchYearLabel;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @linkedinLabel.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn link (https://...)'**
  String get linkedinLabel;

  /// No description provided for @githubLabel.
  ///
  /// In en, this message translates to:
  /// **'GitHub link (https://...)'**
  String get githubLabel;

  /// No description provided for @visibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Who can see my profile'**
  String get visibilityLabel;

  /// No description provided for @visibilityPublic.
  ///
  /// In en, this message translates to:
  /// **'Everyone signed in'**
  String get visibilityPublic;

  /// No description provided for @visibilityBracuOnly.
  ///
  /// In en, this message translates to:
  /// **'Verified BRACU members'**
  String get visibilityBracuOnly;

  /// No description provided for @visibilityPrivate.
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get visibilityPrivate;

  /// No description provided for @visibilityHelp.
  ///
  /// In en, this message translates to:
  /// **'Private profiles do not appear in search or mentor lists.'**
  String get visibilityHelp;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @savedMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get savedMessage;

  /// No description provided for @alumniBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified alumni'**
  String get alumniBadge;

  /// No description provided for @educationTitle.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get educationTitle;

  /// No description provided for @workTitle.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get workTitle;

  /// No description provided for @skillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skillsTitle;

  /// No description provided for @addButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @noneYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing added yet.'**
  String get noneYet;

  /// No description provided for @institutionLabel.
  ///
  /// In en, this message translates to:
  /// **'School / university'**
  String get institutionLabel;

  /// No description provided for @degreeLabel.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get degreeLabel;

  /// No description provided for @fieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Field of study'**
  String get fieldLabel;

  /// No description provided for @startYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Start year'**
  String get startYearLabel;

  /// No description provided for @endYearLabel.
  ///
  /// In en, this message translates to:
  /// **'End year'**
  String get endYearLabel;

  /// No description provided for @jobTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get jobTitleLabel;

  /// No description provided for @companyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get companyLabel;

  /// No description provided for @currentJobLabel.
  ///
  /// In en, this message translates to:
  /// **'I work here now'**
  String get currentJobLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionLabel;

  /// No description provided for @skillLabel.
  ///
  /// In en, this message translates to:
  /// **'Skill'**
  String get skillLabel;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level (1 to 5)'**
  String get levelLabel;

  /// No description provided for @errHeadlineLong.
  ///
  /// In en, this message translates to:
  /// **'Headline must be 200 characters or fewer.'**
  String get errHeadlineLong;

  /// No description provided for @errBioLong.
  ///
  /// In en, this message translates to:
  /// **'About me must be 2000 characters or fewer.'**
  String get errBioLong;

  /// No description provided for @errUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Links must start with https://'**
  String get errUrlInvalid;

  /// No description provided for @errYearInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid year or number.'**
  String get errYearInvalid;

  /// No description provided for @errYearOrder.
  ///
  /// In en, this message translates to:
  /// **'End year cannot be before start year.'**
  String get errYearOrder;

  /// No description provided for @errRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the required field.'**
  String get errRequired;

  /// No description provided for @errPermission.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do that.'**
  String get errPermission;

  /// No description provided for @errNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found.'**
  String get errNotFound;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Those values were not accepted.'**
  String get errInvalidInput;

  /// No description provided for @loadingFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load. Pull back and try again.'**
  String get loadingFailed;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and consents'**
  String get privacyTitle;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Each choice is separate. You can change your mind at any time.'**
  String get privacyIntro;

  /// No description provided for @consentAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI processing'**
  String get consentAiTitle;

  /// No description provided for @consentAiDesc.
  ///
  /// In en, this message translates to:
  /// **'Let AI helpers read your questions and documents. If off, AI features are disabled for you.'**
  String get consentAiDesc;

  /// No description provided for @consentAdmissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Share admission results'**
  String get consentAdmissionsTitle;

  /// No description provided for @consentAdmissionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Show your admission result to other verified users. If off, it stays private.'**
  String get consentAdmissionsDesc;

  /// No description provided for @consentProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile visibility'**
  String get consentProfileTitle;

  /// No description provided for @consentProfileDesc.
  ///
  /// In en, this message translates to:
  /// **'Let other users find and see your profile. If off, mentor matching and booking are limited.'**
  String get consentProfileDesc;

  /// No description provided for @consentAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get consentAnalyticsTitle;

  /// No description provided for @consentAnalyticsDesc.
  ///
  /// In en, this message translates to:
  /// **'Count your activity in OCSAR\'s impact dashboard. If off, you are left out of per-person counts.'**
  String get consentAnalyticsDesc;

  /// No description provided for @requestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data rights'**
  String get requestsTitle;

  /// No description provided for @requestAccess.
  ///
  /// In en, this message translates to:
  /// **'Ask for a copy of my data'**
  String get requestAccess;

  /// No description provided for @requestCorrect.
  ///
  /// In en, this message translates to:
  /// **'Ask to correct my data'**
  String get requestCorrect;

  /// No description provided for @requestErase.
  ///
  /// In en, this message translates to:
  /// **'Ask to delete my data'**
  String get requestErase;

  /// No description provided for @requestWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw consent'**
  String get requestWithdraw;

  /// No description provided for @requestDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get requestDetailLabel;

  /// No description provided for @requestSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get requestSend;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent. OCSAR will reply.'**
  String get requestSent;

  /// No description provided for @requestHistory.
  ///
  /// In en, this message translates to:
  /// **'Your requests'**
  String get requestHistory;

  /// No description provided for @requestStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get requestStatusOpen;

  /// No description provided for @requestStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get requestStatusInProgress;

  /// No description provided for @requestStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get requestStatusDone;

  /// No description provided for @requestStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get requestStatusRejected;

  /// No description provided for @eraseWarning.
  ///
  /// In en, this message translates to:
  /// **'Deleting removes your profile, skills, files and login. This cannot be undone.'**
  String get eraseWarning;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verifyTitle;

  /// No description provided for @verifyStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Your verification'**
  String get verifyStatusTitle;

  /// No description provided for @verifyNone.
  ///
  /// In en, this message translates to:
  /// **'No verification yet.'**
  String get verifyNone;

  /// No description provided for @verifyApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get verifyApproved;

  /// No description provided for @verifyPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get verifyPending;

  /// No description provided for @verifyRejected.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get verifyRejected;

  /// No description provided for @methodBracuEmail.
  ///
  /// In en, this message translates to:
  /// **'BRACU email'**
  String get methodBracuEmail;

  /// No description provided for @methodAlumniRecord.
  ///
  /// In en, this message translates to:
  /// **'Alumni record'**
  String get methodAlumniRecord;

  /// No description provided for @methodManualReview.
  ///
  /// In en, this message translates to:
  /// **'Manual review'**
  String get methodManualReview;

  /// No description provided for @claimTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim your alumni record'**
  String get claimTitle;

  /// No description provided for @claimHelp.
  ///
  /// In en, this message translates to:
  /// **'OCSAR gave you a claim code. Paste it here to link your record. Each code works once.'**
  String get claimHelp;

  /// No description provided for @claimTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Claim code'**
  String get claimTokenLabel;

  /// No description provided for @claimButton.
  ///
  /// In en, this message translates to:
  /// **'Claim record'**
  String get claimButton;

  /// No description provided for @claimDone.
  ///
  /// In en, this message translates to:
  /// **'Done. You are now verified as alumni.'**
  String get claimDone;

  /// No description provided for @errClaimInvalid.
  ///
  /// In en, this message translates to:
  /// **'That code is wrong or has expired. Ask OCSAR for a new one.'**
  String get errClaimInvalid;

  /// No description provided for @errClaimDifferentEmail.
  ///
  /// In en, this message translates to:
  /// **'This code was issued to a different email address.'**
  String get errClaimDifferentEmail;

  /// No description provided for @errClaimNotActive.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email first, then try again.'**
  String get errClaimNotActive;

  /// No description provided for @errClaimEmpty.
  ///
  /// In en, this message translates to:
  /// **'Paste your claim code.'**
  String get errClaimEmpty;

  /// No description provided for @staffQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification queue'**
  String get staffQueueTitle;

  /// No description provided for @approveButton.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approveButton;

  /// No description provided for @rejectButton.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectButton;

  /// No description provided for @queueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting.'**
  String get queueEmpty;

  /// No description provided for @reviewDone.
  ///
  /// In en, this message translates to:
  /// **'Decision saved.'**
  String get reviewDone;

  /// No description provided for @staffOnly.
  ///
  /// In en, this message translates to:
  /// **'This page is for OCSAR staff.'**
  String get staffOnly;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'If that address has an account, we sent a reset link.'**
  String get resetEmailSent;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get resetTitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @updatePasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePasswordButton;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get passwordUpdated;

  /// No description provided for @importResumeButton.
  ///
  /// In en, this message translates to:
  /// **'Import from resume'**
  String get importResumeButton;

  /// No description provided for @resumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from resume'**
  String get resumeTitle;

  /// No description provided for @resumeIntro.
  ///
  /// In en, this message translates to:
  /// **'Upload your resume as a PDF, a Word file (.docx) or a photo. It is read on our own server and we suggest profile fields. You review everything before anything is saved.'**
  String get resumeIntro;

  /// No description provided for @resumeConsentNote.
  ///
  /// In en, this message translates to:
  /// **'This needs the \"AI processing\" consent in your privacy settings.'**
  String get resumeConsentNote;

  /// No description provided for @resumeOpenPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Open privacy settings'**
  String get resumeOpenPrivacy;

  /// No description provided for @resumeChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get resumeChoose;

  /// No description provided for @resumeUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get resumeUploading;

  /// No description provided for @resumeReading.
  ///
  /// In en, this message translates to:
  /// **'Reading your resume. This can take a minute.'**
  String get resumeReading;

  /// No description provided for @resumeReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review the suggestions'**
  String get resumeReviewTitle;

  /// No description provided for @resumeReviewHelp.
  ///
  /// In en, this message translates to:
  /// **'Untick anything that is wrong. Nothing is saved until you press Apply.'**
  String get resumeReviewHelp;

  /// No description provided for @resumeHeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get resumeHeadlineLabel;

  /// No description provided for @resumeLinkedinLabel.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get resumeLinkedinLabel;

  /// No description provided for @resumeGithubLabel.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get resumeGithubLabel;

  /// No description provided for @resumeEducationLabel.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get resumeEducationLabel;

  /// No description provided for @resumeWorkLabel.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get resumeWorkLabel;

  /// No description provided for @resumeSkillsLabel.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get resumeSkillsLabel;

  /// No description provided for @resumeFound.
  ///
  /// In en, this message translates to:
  /// **'Found: {line}'**
  String resumeFound(String line);

  /// No description provided for @resumeUnmatched.
  ///
  /// In en, this message translates to:
  /// **'Not in our skill list, so not added: {names}'**
  String resumeUnmatched(String names);

  /// No description provided for @resumeNothingFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find anything to suggest.'**
  String get resumeNothingFound;

  /// No description provided for @resumeApply.
  ///
  /// In en, this message translates to:
  /// **'Apply selected'**
  String get resumeApply;

  /// No description provided for @resumeStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get resumeStartOver;

  /// No description provided for @resumeDone.
  ///
  /// In en, this message translates to:
  /// **'Added {count} items to your profile.'**
  String resumeDone(int count);

  /// No description provided for @resumeBackToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to my profile'**
  String get resumeBackToProfile;

  /// No description provided for @errResumeConsent.
  ///
  /// In en, this message translates to:
  /// **'Turn on \"AI processing\" in your privacy settings first.'**
  String get errResumeConsent;

  /// No description provided for @errResumeLimit.
  ///
  /// In en, this message translates to:
  /// **'You reached today\'s limit of 5 resumes. Try again tomorrow.'**
  String get errResumeLimit;

  /// No description provided for @errResumeType.
  ///
  /// In en, this message translates to:
  /// **'Only PDF, .docx, PNG and JPG files are accepted.'**
  String get errResumeType;

  /// No description provided for @errResumeTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That file is larger than 10 MB.'**
  String get errResumeTooLarge;

  /// No description provided for @errResumeNoText.
  ///
  /// In en, this message translates to:
  /// **'We could not find readable text in that file.'**
  String get errResumeNoText;

  /// No description provided for @errResumeUnreadable.
  ///
  /// In en, this message translates to:
  /// **'That file could not be opened. Is it damaged or password protected?'**
  String get errResumeUnreadable;

  /// No description provided for @errResumeOcr.
  ///
  /// In en, this message translates to:
  /// **'Reading photos and scans is not set up on this server yet. Try a text PDF or a Word file.'**
  String get errResumeOcr;

  /// No description provided for @errResumeModel.
  ///
  /// In en, this message translates to:
  /// **'The reading service is not available right now. Try again later.'**
  String get errResumeModel;

  /// No description provided for @errResumeTimeout.
  ///
  /// In en, this message translates to:
  /// **'This is taking too long. Try again in a few minutes.'**
  String get errResumeTimeout;

  /// No description provided for @hubForum.
  ///
  /// In en, this message translates to:
  /// **'Q&A forum'**
  String get hubForum;

  /// No description provided for @hubForumSub.
  ///
  /// In en, this message translates to:
  /// **'Ask questions and answer others'**
  String get hubForumSub;

  /// No description provided for @hubModeration.
  ///
  /// In en, this message translates to:
  /// **'Moderation queue'**
  String get hubModeration;

  /// No description provided for @hubModerationSub.
  ///
  /// In en, this message translates to:
  /// **'Staff only: reported posts'**
  String get hubModerationSub;

  /// No description provided for @forumTitle.
  ///
  /// In en, this message translates to:
  /// **'Q&A forum'**
  String get forumTitle;

  /// No description provided for @forumSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search questions'**
  String get forumSearchHint;

  /// No description provided for @forumTabNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get forumTabNewest;

  /// No description provided for @forumTabTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get forumTabTop;

  /// No description provided for @forumTabUnanswered.
  ///
  /// In en, this message translates to:
  /// **'Unanswered'**
  String get forumTabUnanswered;

  /// No description provided for @forumAskButton.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get forumAskButton;

  /// No description provided for @forumEmpty.
  ///
  /// In en, this message translates to:
  /// **'No questions yet. Be the first to ask.'**
  String get forumEmpty;

  /// No description provided for @forumEmptySearch.
  ///
  /// In en, this message translates to:
  /// **'No questions match your search.'**
  String get forumEmptySearch;

  /// No description provided for @forumRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get forumRetry;

  /// No description provided for @forumAnswerCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No answers yet} =1{1 answer} other{{count} answers}}'**
  String forumAnswerCount(int count);

  /// No description provided for @forumAlumniBadge.
  ///
  /// In en, this message translates to:
  /// **'Alumni'**
  String get forumAlumniBadge;

  /// No description provided for @forumAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get forumAnonymous;

  /// No description provided for @forumEdited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get forumEdited;

  /// No description provided for @forumAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted answer'**
  String get forumAccepted;

  /// No description provided for @forumAcceptButton.
  ///
  /// In en, this message translates to:
  /// **'Accept this answer'**
  String get forumAcceptButton;

  /// No description provided for @forumUpvote.
  ///
  /// In en, this message translates to:
  /// **'Vote up'**
  String get forumUpvote;

  /// No description provided for @forumDownvote.
  ///
  /// In en, this message translates to:
  /// **'Vote down'**
  String get forumDownvote;

  /// No description provided for @forumYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get forumYourAnswer;

  /// No description provided for @forumPostAnswer.
  ///
  /// In en, this message translates to:
  /// **'Post answer'**
  String get forumPostAnswer;

  /// No description provided for @forumAddComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get forumAddComment;

  /// No description provided for @forumPostComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get forumPostComment;

  /// No description provided for @forumEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get forumEdit;

  /// No description provided for @forumDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get forumDelete;

  /// No description provided for @forumReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get forumReport;

  /// No description provided for @forumSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get forumSave;

  /// No description provided for @forumCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get forumCancel;

  /// No description provided for @forumDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this? You cannot undo it.'**
  String get forumDeleteConfirm;

  /// No description provided for @forumReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get forumReportTitle;

  /// No description provided for @forumReasonScam.
  ///
  /// In en, this message translates to:
  /// **'Scam'**
  String get forumReasonScam;

  /// No description provided for @forumReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get forumReasonSpam;

  /// No description provided for @forumReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get forumReasonHarassment;

  /// No description provided for @forumReasonWrongInfo.
  ///
  /// In en, this message translates to:
  /// **'Wrong information'**
  String get forumReasonWrongInfo;

  /// No description provided for @forumReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get forumReasonOther;

  /// No description provided for @forumNoticePosted.
  ///
  /// In en, this message translates to:
  /// **'Posted.'**
  String get forumNoticePosted;

  /// No description provided for @forumNoticeReported.
  ///
  /// In en, this message translates to:
  /// **'Thanks. Staff will look at it.'**
  String get forumNoticeReported;

  /// No description provided for @forumNoticeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted.'**
  String get forumNoticeDeleted;

  /// No description provided for @forumNoticeEdited.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get forumNoticeEdited;

  /// No description provided for @forumNoticeResolved.
  ///
  /// In en, this message translates to:
  /// **'Done.'**
  String get forumNoticeResolved;

  /// No description provided for @forumErrRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You have reached today\'s limit. Please try again tomorrow.'**
  String get forumErrRateLimited;

  /// No description provided for @forumErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do that.'**
  String get forumErrNotAllowed;

  /// No description provided for @forumErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'This post is no longer available.'**
  String get forumErrNotFound;

  /// No description provided for @forumErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check what you wrote and try again.'**
  String get forumErrInvalid;

  /// No description provided for @forumErrAlreadyReported.
  ///
  /// In en, this message translates to:
  /// **'You already reported this.'**
  String get forumErrAlreadyReported;

  /// No description provided for @forumErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server. Check your connection and try again.'**
  String get forumErrNetwork;

  /// No description provided for @forumErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get forumErrUnknown;

  /// No description provided for @askTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get askTitle;

  /// No description provided for @askTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get askTitleLabel;

  /// No description provided for @askBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get askBodyLabel;

  /// No description provided for @askTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags (up to 5)'**
  String get askTagsLabel;

  /// No description provided for @askAnonymousLabel.
  ///
  /// In en, this message translates to:
  /// **'Post anonymously'**
  String get askAnonymousLabel;

  /// No description provided for @askAnonymousExplain.
  ///
  /// In en, this message translates to:
  /// **'Other members will not see your name. Staff can see it if the question is reported.'**
  String get askAnonymousExplain;

  /// No description provided for @askSubmit.
  ///
  /// In en, this message translates to:
  /// **'Post question'**
  String get askSubmit;

  /// No description provided for @askTitleTooShort.
  ///
  /// In en, this message translates to:
  /// **'The title needs at least 10 characters.'**
  String get askTitleTooShort;

  /// No description provided for @askTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'The title can be at most 250 characters.'**
  String get askTitleTooLong;

  /// No description provided for @askBodyTooLong.
  ///
  /// In en, this message translates to:
  /// **'The details can be at most 10000 characters.'**
  String get askBodyTooLong;

  /// No description provided for @askTooManyTags.
  ///
  /// In en, this message translates to:
  /// **'You can pick at most 5 tags.'**
  String get askTooManyTags;

  /// No description provided for @modTitle.
  ///
  /// In en, this message translates to:
  /// **'Moderation queue'**
  String get modTitle;

  /// No description provided for @modEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reports are waiting.'**
  String get modEmpty;

  /// No description provided for @modDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get modDismiss;

  /// No description provided for @modRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get modRemove;

  /// No description provided for @modRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get modRestore;

  /// No description provided for @modReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal author'**
  String get modReveal;

  /// No description provided for @modRevealConfirm.
  ///
  /// In en, this message translates to:
  /// **'Revealing the author is recorded in the audit log. Continue?'**
  String get modRevealConfirm;

  /// No description provided for @modRevealed.
  ///
  /// In en, this message translates to:
  /// **'Author: {name}'**
  String modRevealed(String name);

  /// No description provided for @modReportCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 report} other{{count} reports}}'**
  String modReportCount(int count);

  /// No description provided for @modAnonymousQuestion.
  ///
  /// In en, this message translates to:
  /// **'Anonymous question'**
  String get modAnonymousQuestion;

  /// No description provided for @modNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get modNoteLabel;

  /// No description provided for @modTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get modTagsTitle;

  /// No description provided for @modTagHint.
  ///
  /// In en, this message translates to:
  /// **'New tag name'**
  String get modTagHint;

  /// No description provided for @modTagAdd.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get modTagAdd;

  /// No description provided for @modTagRetire.
  ///
  /// In en, this message translates to:
  /// **'Retire'**
  String get modTagRetire;

  /// No description provided for @modTagActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get modTagActivate;

  /// No description provided for @pfAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get pfAdd;

  /// No description provided for @pfBio.
  ///
  /// In en, this message translates to:
  /// **'About me'**
  String get pfBio;

  /// No description provided for @pfBloodGroup.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get pfBloodGroup;

  /// No description provided for @pfChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get pfChangePhoto;

  /// No description provided for @pfCompleteness.
  ///
  /// In en, this message translates to:
  /// **'Profile {score}% complete'**
  String pfCompleteness(int score);

  /// No description provided for @pfContactEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact email'**
  String get pfContactEmail;

  /// No description provided for @pfCurrentlyWorking.
  ///
  /// In en, this message translates to:
  /// **'I currently work here'**
  String get pfCurrentlyWorking;

  /// No description provided for @pfCvAutofillNote.
  ///
  /// In en, this message translates to:
  /// **'Importing a CV fills the form for you to check. Nothing is saved until you press Save.'**
  String get pfCvAutofillNote;

  /// No description provided for @pfCvHave.
  ///
  /// In en, this message translates to:
  /// **'A CV is uploaded'**
  String get pfCvHave;

  /// No description provided for @pfCvNone.
  ///
  /// In en, this message translates to:
  /// **'No CV uploaded yet'**
  String get pfCvNone;

  /// No description provided for @pfCvOpen.
  ///
  /// In en, this message translates to:
  /// **'Open CV'**
  String get pfCvOpen;

  /// No description provided for @pfCvReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace CV'**
  String get pfCvReplace;

  /// No description provided for @pfCvRules.
  ///
  /// In en, this message translates to:
  /// **'PDF only, up to 5 MB. Only you and staff can open it.'**
  String get pfCvRules;

  /// No description provided for @pfCvUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload CV'**
  String get pfCvUpload;

  /// No description provided for @pfDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get pfDelete;

  /// No description provided for @pfDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get pfDescription;

  /// No description provided for @pfDob.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get pfDob;

  /// No description provided for @pfEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get pfEdit;

  /// No description provided for @pfEduCgpa.
  ///
  /// In en, this message translates to:
  /// **'CGPA'**
  String get pfEduCgpa;

  /// No description provided for @pfEduClass.
  ///
  /// In en, this message translates to:
  /// **'Class or grade'**
  String get pfEduClass;

  /// No description provided for @pfEduDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get pfEduDegree;

  /// No description provided for @pfEduInstitution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get pfEduInstitution;

  /// No description provided for @pfEduPassingYear.
  ///
  /// In en, this message translates to:
  /// **'Passing year'**
  String get pfEduPassingYear;

  /// No description provided for @pfEduProgram.
  ///
  /// In en, this message translates to:
  /// **'Program or major'**
  String get pfEduProgram;

  /// No description provided for @pfEduVerifyNote.
  ///
  /// In en, this message translates to:
  /// **'BRAC University entries can be verified by staff.'**
  String get pfEduVerifyNote;

  /// No description provided for @pfErrBioLong.
  ///
  /// In en, this message translates to:
  /// **'Keep it under 500 characters'**
  String get pfErrBioLong;

  /// No description provided for @pfErrCgpa.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 0 to 4.00'**
  String get pfErrCgpa;

  /// No description provided for @pfErrDateOrder.
  ///
  /// In en, this message translates to:
  /// **'End date must be after the start date'**
  String get pfErrDateOrder;

  /// No description provided for @pfErrDescriptionLong.
  ///
  /// In en, this message translates to:
  /// **'Keep it under 500 characters'**
  String get pfErrDescriptionLong;

  /// No description provided for @pfErrDob.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid date of birth'**
  String get pfErrDob;

  /// No description provided for @pfErrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get pfErrEmail;

  /// No description provided for @pfErrFileSize.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 5 MB'**
  String get pfErrFileSize;

  /// No description provided for @pfErrFileType.
  ///
  /// In en, this message translates to:
  /// **'Only PDF files are allowed'**
  String get pfErrFileType;

  /// No description provided for @pfErrHeadlineLong.
  ///
  /// In en, this message translates to:
  /// **'Keep it under 160 characters'**
  String get pfErrHeadlineLong;

  /// No description provided for @pfErrObjectiveLong.
  ///
  /// In en, this message translates to:
  /// **'Keep it under 300 characters'**
  String get pfErrObjectiveLong;

  /// No description provided for @pfErrPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get pfErrPhone;

  /// No description provided for @pfErrRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get pfErrRequired;

  /// No description provided for @pfErrTooManySkills.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 30 skills'**
  String get pfErrTooManySkills;

  /// No description provided for @pfErrUrl.
  ///
  /// In en, this message translates to:
  /// **'Links must start with https://'**
  String get pfErrUrl;

  /// No description provided for @pfErrYear.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid year'**
  String get pfErrYear;

  /// No description provided for @pfErrYearOrder.
  ///
  /// In en, this message translates to:
  /// **'End year must not be before start year'**
  String get pfErrYearOrder;

  /// No description provided for @pfFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get pfFullName;

  /// No description provided for @pfGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get pfGender;

  /// No description provided for @pfGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get pfGenderFemale;

  /// No description provided for @pfGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get pfGenderMale;

  /// No description provided for @pfGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get pfGenderOther;

  /// No description provided for @pfGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get pfGithub;

  /// No description provided for @pfJobCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get pfJobCompany;

  /// No description provided for @pfJobDepartment.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get pfJobDepartment;

  /// No description provided for @pfJobDuties.
  ///
  /// In en, this message translates to:
  /// **'Duties'**
  String get pfJobDuties;

  /// No description provided for @pfJobEnd.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get pfJobEnd;

  /// No description provided for @pfJobPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get pfJobPosition;

  /// No description provided for @pfJobStart.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get pfJobStart;

  /// No description provided for @pfLangBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get pfLangBasic;

  /// No description provided for @pfLangFluent.
  ///
  /// In en, this message translates to:
  /// **'Fluent'**
  String get pfLangFluent;

  /// No description provided for @pfLangGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get pfLangGood;

  /// No description provided for @pfLangName.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get pfLangName;

  /// No description provided for @pfLangRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get pfLangRead;

  /// No description provided for @pfLangSpeak.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get pfLangSpeak;

  /// No description provided for @pfLangWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get pfLangWrite;

  /// No description provided for @pfLevelHidden.
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get pfLevelHidden;

  /// No description provided for @pfLevelMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get pfLevelMembers;

  /// No description provided for @pfLevelPublic.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get pfLevelPublic;

  /// No description provided for @pfLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get pfLink;

  /// No description provided for @pfLinkedin.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn'**
  String get pfLinkedin;

  /// No description provided for @pfLinksHttps.
  ///
  /// In en, this message translates to:
  /// **'Links must start with https://'**
  String get pfLinksHttps;

  /// No description provided for @pfListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing added yet'**
  String get pfListEmpty;

  /// No description provided for @pfMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Member profile'**
  String get pfMemberTitle;

  /// No description provided for @pfMissing.
  ///
  /// In en, this message translates to:
  /// **'Still missing'**
  String get pfMissing;

  /// No description provided for @pfNationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get pfNationality;

  /// No description provided for @pfNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet'**
  String get pfNothingYet;

  /// No description provided for @pfObjective.
  ///
  /// In en, this message translates to:
  /// **'Career objective'**
  String get pfObjective;

  /// No description provided for @pfOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get pfOngoing;

  /// No description provided for @pfOpenHiring.
  ///
  /// In en, this message translates to:
  /// **'Hiring'**
  String get pfOpenHiring;

  /// No description provided for @pfOpenInternships.
  ///
  /// In en, this message translates to:
  /// **'Internships'**
  String get pfOpenInternships;

  /// No description provided for @pfOpenMentoring.
  ///
  /// In en, this message translates to:
  /// **'Mentoring'**
  String get pfOpenMentoring;

  /// No description provided for @pfOpenReferrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get pfOpenReferrals;

  /// No description provided for @pfOpenTo.
  ///
  /// In en, this message translates to:
  /// **'Open to'**
  String get pfOpenTo;

  /// No description provided for @pfPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get pfPhone;

  /// No description provided for @pfPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio'**
  String get pfPortfolio;

  /// No description provided for @pfPrTitle.
  ///
  /// In en, this message translates to:
  /// **'Project title'**
  String get pfPrTitle;

  /// No description provided for @pfRefContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get pfRefContact;

  /// No description provided for @pfRefName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get pfRefName;

  /// No description provided for @pfRefOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get pfRefOrganization;

  /// No description provided for @pfRefPrivateNote.
  ///
  /// In en, this message translates to:
  /// **'References are seen only by you and staff.'**
  String get pfRefPrivateNote;

  /// No description provided for @pfRefRelation.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get pfRefRelation;

  /// No description provided for @pfReligion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get pfReligion;

  /// No description provided for @pfSecContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get pfSecContact;

  /// No description provided for @pfSecCv.
  ///
  /// In en, this message translates to:
  /// **'CV'**
  String get pfSecCv;

  /// No description provided for @pfSecEducation.
  ///
  /// In en, this message translates to:
  /// **'Academic qualifications'**
  String get pfSecEducation;

  /// No description provided for @pfSecEmployment.
  ///
  /// In en, this message translates to:
  /// **'Employment'**
  String get pfSecEmployment;

  /// No description provided for @pfSecLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get pfSecLanguages;

  /// No description provided for @pfSecObjective.
  ///
  /// In en, this message translates to:
  /// **'Career objective'**
  String get pfSecObjective;

  /// No description provided for @pfSecPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get pfSecPersonal;

  /// No description provided for @pfSecProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get pfSecProjects;

  /// No description provided for @pfSecReferences.
  ///
  /// In en, this message translates to:
  /// **'References'**
  String get pfSecReferences;

  /// No description provided for @pfSecSkills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get pfSecSkills;

  /// No description provided for @pfSecTraining.
  ///
  /// In en, this message translates to:
  /// **'Training and certificates'**
  String get pfSecTraining;

  /// No description provided for @pfSkillBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get pfSkillBeginner;

  /// No description provided for @pfSkillCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} skills'**
  String pfSkillCount(int count, int max);

  /// No description provided for @pfSkillExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get pfSkillExpert;

  /// No description provided for @pfSkillIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get pfSkillIntermediate;

  /// No description provided for @pfSkillSearch.
  ///
  /// In en, this message translates to:
  /// **'Search or add a skill'**
  String get pfSkillSearch;

  /// No description provided for @pfTrAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach certificate (optional)'**
  String get pfTrAttach;

  /// No description provided for @pfTrAttached.
  ///
  /// In en, this message translates to:
  /// **'Certificate attached'**
  String get pfTrAttached;

  /// No description provided for @pfTrProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get pfTrProvider;

  /// No description provided for @pfTrTitle.
  ///
  /// In en, this message translates to:
  /// **'Training title'**
  String get pfTrTitle;

  /// No description provided for @pfVerifiedByStaff.
  ///
  /// In en, this message translates to:
  /// **'Verified by staff'**
  String get pfVerifiedByStaff;

  /// No description provided for @pfYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get pfYear;

  /// No description provided for @opTitle.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get opTitle;

  /// No description provided for @opSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search jobs, internships, scholarships'**
  String get opSearchHint;

  /// No description provided for @opFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get opFilters;

  /// No description provided for @opClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get opClear;

  /// No description provided for @opApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get opApplyFilters;

  /// No description provided for @opLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get opLocation;

  /// No description provided for @opRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get opRemote;

  /// No description provided for @opHasReferral.
  ///
  /// In en, this message translates to:
  /// **'Referral possible'**
  String get opHasReferral;

  /// No description provided for @opDeadlineSoon.
  ///
  /// In en, this message translates to:
  /// **'Deadline within 7 days'**
  String get opDeadlineSoon;

  /// No description provided for @opSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get opSortNewest;

  /// No description provided for @opSortDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get opSortDeadline;

  /// No description provided for @opEmpty.
  ///
  /// In en, this message translates to:
  /// **'No opportunities match.'**
  String get opEmpty;

  /// No description provided for @opRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get opRetry;

  /// No description provided for @opPostButton.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get opPostButton;

  /// No description provided for @opMyPosts.
  ///
  /// In en, this message translates to:
  /// **'My posts'**
  String get opMyPosts;

  /// No description provided for @opTypeJob.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get opTypeJob;

  /// No description provided for @opTypeInternship.
  ///
  /// In en, this message translates to:
  /// **'Internship'**
  String get opTypeInternship;

  /// No description provided for @opTypeScholarship.
  ///
  /// In en, this message translates to:
  /// **'Scholarship'**
  String get opTypeScholarship;

  /// No description provided for @opTypeFellowship.
  ///
  /// In en, this message translates to:
  /// **'Fellowship'**
  String get opTypeFellowship;

  /// No description provided for @opTypeHackathon.
  ///
  /// In en, this message translates to:
  /// **'Hackathon'**
  String get opTypeHackathon;

  /// No description provided for @opDeadlineOn.
  ///
  /// In en, this message translates to:
  /// **'Deadline {date}'**
  String opDeadlineOn(String date);

  /// No description provided for @opDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Opportunity'**
  String get opDetailTitle;

  /// No description provided for @opSkillsRequired.
  ///
  /// In en, this message translates to:
  /// **'Skills asked for'**
  String get opSkillsRequired;

  /// No description provided for @opMinCgpaIs.
  ///
  /// In en, this message translates to:
  /// **'Minimum CGPA: {value}'**
  String opMinCgpaIs(String value);

  /// No description provided for @opDegreeIs.
  ///
  /// In en, this message translates to:
  /// **'Degree: {degree}'**
  String opDegreeIs(String degree);

  /// No description provided for @opFitScore.
  ///
  /// In en, this message translates to:
  /// **'Fit {score}%'**
  String opFitScore(int score);

  /// No description provided for @opMissingSkills.
  ///
  /// In en, this message translates to:
  /// **'Missing: {skills}'**
  String opMissingSkills(String skills);

  /// No description provided for @opNotEligible.
  ///
  /// In en, this message translates to:
  /// **'You may not meet the CGPA or degree requirement.'**
  String get opNotEligible;

  /// No description provided for @opEligibilityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Add your CGPA and degree to your profile to check eligibility.'**
  String get opEligibilityUnknown;

  /// No description provided for @opApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get opApply;

  /// No description provided for @opAskReferral.
  ///
  /// In en, this message translates to:
  /// **'Ask for a referral'**
  String get opAskReferral;

  /// No description provided for @opShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get opShare;

  /// No description provided for @opReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get opReport;

  /// No description provided for @opReported.
  ///
  /// In en, this message translates to:
  /// **'Thank you. Staff will look at this post.'**
  String get opReported;

  /// No description provided for @opLeavingTitle.
  ///
  /// In en, this message translates to:
  /// **'You are leaving the app'**
  String get opLeavingTitle;

  /// No description provided for @opLeavingBody.
  ///
  /// In en, this message translates to:
  /// **'This link belongs to the poster, not to OCSAR. Never pay money or share your NID, passport, bank details or an OTP to apply.'**
  String get opLeavingBody;

  /// No description provided for @opContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get opContinue;

  /// No description provided for @opCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get opCancel;

  /// No description provided for @opReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get opReportTitle;

  /// No description provided for @opReasonScam.
  ///
  /// In en, this message translates to:
  /// **'Looks like a scam'**
  String get opReasonScam;

  /// No description provided for @opReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get opReasonSpam;

  /// No description provided for @opReasonWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong information'**
  String get opReasonWrong;

  /// No description provided for @opReasonHarass.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get opReasonHarass;

  /// No description provided for @opReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get opReasonOther;

  /// No description provided for @opDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Posted by a member and approved by OCSAR staff. OCSAR does not guarantee any employer.'**
  String get opDisclaimer;

  /// No description provided for @opPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Post an opportunity'**
  String get opPostTitle;

  /// No description provided for @opEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get opEditTitle;

  /// No description provided for @opReviewNotice.
  ///
  /// In en, this message translates to:
  /// **'OCSAR staff review every post before others can see it.'**
  String get opReviewNotice;

  /// No description provided for @opFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get opFieldTitle;

  /// No description provided for @opFieldOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get opFieldOrganization;

  /// No description provided for @opFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get opFieldDescription;

  /// No description provided for @opFieldSkills.
  ///
  /// In en, this message translates to:
  /// **'Required skills'**
  String get opFieldSkills;

  /// No description provided for @opFieldSkillsHelp.
  ///
  /// In en, this message translates to:
  /// **'Separate with commas'**
  String get opFieldSkillsHelp;

  /// No description provided for @opFieldMinCgpa.
  ///
  /// In en, this message translates to:
  /// **'Minimum CGPA (optional)'**
  String get opFieldMinCgpa;

  /// No description provided for @opFieldDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree (optional)'**
  String get opFieldDegree;

  /// No description provided for @opFieldDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline (optional)'**
  String get opFieldDeadline;

  /// No description provided for @opFieldLink.
  ///
  /// In en, this message translates to:
  /// **'Apply link'**
  String get opFieldLink;

  /// No description provided for @opFieldLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'https only. Short links such as bit.ly are not allowed.'**
  String get opFieldLinkHelp;

  /// No description provided for @opFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Apply email'**
  String get opFieldEmail;

  /// No description provided for @opFieldHasReferral.
  ///
  /// In en, this message translates to:
  /// **'I can give referrals for this post'**
  String get opFieldHasReferral;

  /// No description provided for @opIssueTitleShort.
  ///
  /// In en, this message translates to:
  /// **'The title needs at least 5 characters.'**
  String get opIssueTitleShort;

  /// No description provided for @opIssueTitleLong.
  ///
  /// In en, this message translates to:
  /// **'The title is too long.'**
  String get opIssueTitleLong;

  /// No description provided for @opIssueOrganization.
  ///
  /// In en, this message translates to:
  /// **'Enter the organization.'**
  String get opIssueOrganization;

  /// No description provided for @opIssueDescShort.
  ///
  /// In en, this message translates to:
  /// **'The description needs at least 20 characters.'**
  String get opIssueDescShort;

  /// No description provided for @opIssueDescLong.
  ///
  /// In en, this message translates to:
  /// **'The description is too long.'**
  String get opIssueDescLong;

  /// No description provided for @opIssueSkills.
  ///
  /// In en, this message translates to:
  /// **'Up to 15 skills.'**
  String get opIssueSkills;

  /// No description provided for @opIssueCgpa.
  ///
  /// In en, this message translates to:
  /// **'CGPA must be between 0 and 4.'**
  String get opIssueCgpa;

  /// No description provided for @opIssueDeadline.
  ///
  /// In en, this message translates to:
  /// **'The deadline must be in the future.'**
  String get opIssueDeadline;

  /// No description provided for @opIssueContact.
  ///
  /// In en, this message translates to:
  /// **'Give an apply link or an email.'**
  String get opIssueContact;

  /// No description provided for @opPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get opPreview;

  /// No description provided for @opPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'This is how the post will look after approval.'**
  String get opPreviewHint;

  /// No description provided for @opBackToForm.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get opBackToForm;

  /// No description provided for @opSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send for review'**
  String get opSubmit;

  /// No description provided for @opSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Sent. Staff will review it, and you will get a notification.'**
  String get opSubmitted;

  /// No description provided for @opMyPostsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no posts yet.'**
  String get opMyPostsEmpty;

  /// No description provided for @opStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get opStatusPending;

  /// No description provided for @opStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get opStatusApproved;

  /// No description provided for @opStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get opStatusRejected;

  /// No description provided for @opStatusFlagged.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get opStatusFlagged;

  /// No description provided for @opStatusRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get opStatusRemoved;

  /// No description provided for @opStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get opStatusClosed;

  /// No description provided for @opRejectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String opRejectedBecause(String reason);

  /// No description provided for @opWaitingReview.
  ///
  /// In en, this message translates to:
  /// **'Waiting for staff review.'**
  String get opWaitingReview;

  /// No description provided for @opEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get opEdit;

  /// No description provided for @opClosePost.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get opClosePost;

  /// No description provided for @opModerationTitle.
  ///
  /// In en, this message translates to:
  /// **'Review opportunities'**
  String get opModerationTitle;

  /// No description provided for @opQueueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review.'**
  String get opQueueEmpty;

  /// No description provided for @opApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get opApprove;

  /// No description provided for @opReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get opReject;

  /// No description provided for @opHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get opHold;

  /// No description provided for @opRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this post'**
  String get opRejectTitle;

  /// No description provided for @opRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get opRejectReason;

  /// No description provided for @opBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get opBack;

  /// No description provided for @opScamScore.
  ///
  /// In en, this message translates to:
  /// **'Scam hint {score}'**
  String opScamScore(String score);

  /// No description provided for @opReports.
  ///
  /// In en, this message translates to:
  /// **'{count} reports'**
  String opReports(int count);

  /// No description provided for @opSignalFee.
  ///
  /// In en, this message translates to:
  /// **'Asks for a fee'**
  String get opSignalFee;

  /// No description provided for @opSignalChat.
  ///
  /// In en, this message translates to:
  /// **'Chat app only'**
  String get opSignalChat;

  /// No description provided for @opSignalCompany.
  ///
  /// In en, this message translates to:
  /// **'Unknown company'**
  String get opSignalCompany;

  /// No description provided for @opSignalSensitive.
  ///
  /// In en, this message translates to:
  /// **'Asks for ID or bank data'**
  String get opSignalSensitive;

  /// No description provided for @opSignalPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure wording'**
  String get opSignalPressure;

  /// No description provided for @opSignalTooGood.
  ///
  /// In en, this message translates to:
  /// **'Too good to be true'**
  String get opSignalTooGood;

  /// No description provided for @opSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Who can post'**
  String get opSettingsTitle;

  /// No description provided for @opSettingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose who may post opportunities.'**
  String get opSettingsHelp;

  /// No description provided for @opModeVerified.
  ///
  /// In en, this message translates to:
  /// **'Any verified member'**
  String get opModeVerified;

  /// No description provided for @opModeAlumni.
  ///
  /// In en, this message translates to:
  /// **'Alumni and staff'**
  String get opModeAlumni;

  /// No description provided for @opModeStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff only'**
  String get opModeStaff;

  /// No description provided for @opSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get opSettingsSaved;

  /// No description provided for @opErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do this.'**
  String get opErrNotAllowed;

  /// No description provided for @opErrLimit.
  ///
  /// In en, this message translates to:
  /// **'You reached a limit. Finish or withdraw an open request, or try again tomorrow.'**
  String get opErrLimit;

  /// No description provided for @opErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'This post or request is not available.'**
  String get opErrNotFound;

  /// No description provided for @opErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Try again.'**
  String get opErrNetwork;

  /// No description provided for @opErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get opErrUnknown;

  /// No description provided for @opErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check the form.'**
  String get opErrInvalid;

  /// No description provided for @opErrLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with https:// and must not be a short link or an IP address.'**
  String get opErrLink;

  /// No description provided for @opErrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get opErrEmail;

  /// No description provided for @opErrCandidate.
  ///
  /// In en, this message translates to:
  /// **'This person cannot be asked for a referral.'**
  String get opErrCandidate;

  /// No description provided for @opErrResume.
  ///
  /// In en, this message translates to:
  /// **'Choose one of your own uploaded files.'**
  String get opErrResume;

  /// No description provided for @opErrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already asked this person about this post.'**
  String get opErrDuplicate;

  /// No description provided for @opErrTransition.
  ///
  /// In en, this message translates to:
  /// **'This change is not allowed.'**
  String get opErrTransition;

  /// No description provided for @opErrReason.
  ///
  /// In en, this message translates to:
  /// **'A reason is required.'**
  String get opErrReason;

  /// No description provided for @opErrHasReferral.
  ///
  /// In en, this message translates to:
  /// **'Only alumni can offer referrals.'**
  String get opErrHasReferral;

  /// No description provided for @opErrAlreadyReported.
  ///
  /// In en, this message translates to:
  /// **'You already reported this post.'**
  String get opErrAlreadyReported;

  /// No description provided for @rfRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for a referral'**
  String get rfRequestTitle;

  /// No description provided for @rfChoosePerson.
  ///
  /// In en, this message translates to:
  /// **'Who do you want to ask?'**
  String get rfChoosePerson;

  /// No description provided for @rfReasonPoster.
  ///
  /// In en, this message translates to:
  /// **'Posted this'**
  String get rfReasonPoster;

  /// No description provided for @rfReasonColleague.
  ///
  /// In en, this message translates to:
  /// **'Works there'**
  String get rfReasonColleague;

  /// No description provided for @rfChooseResume.
  ///
  /// In en, this message translates to:
  /// **'Attach a file'**
  String get rfChooseResume;

  /// No description provided for @rfNoResume.
  ///
  /// In en, this message translates to:
  /// **'You have no uploaded CV or resume yet.'**
  String get rfNoResume;

  /// No description provided for @rfUploadCv.
  ///
  /// In en, this message translates to:
  /// **'Upload a CV'**
  String get rfUploadCv;

  /// No description provided for @rfMessage.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get rfMessage;

  /// No description provided for @rfMessageHelp.
  ///
  /// In en, this message translates to:
  /// **'Up to 500 characters'**
  String get rfMessageHelp;

  /// No description provided for @rfIssueCandidate.
  ///
  /// In en, this message translates to:
  /// **'Choose a person.'**
  String get rfIssueCandidate;

  /// No description provided for @rfIssueResume.
  ///
  /// In en, this message translates to:
  /// **'Attach a file.'**
  String get rfIssueResume;

  /// No description provided for @rfIssueMessage.
  ///
  /// In en, this message translates to:
  /// **'The message is too long.'**
  String get rfIssueMessage;

  /// No description provided for @rfSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get rfSend;

  /// No description provided for @rfRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent.'**
  String get rfRequestSent;

  /// No description provided for @rfNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'Nobody can be asked for this post.'**
  String get rfNoCandidates;

  /// No description provided for @rfMyReferrals.
  ///
  /// In en, this message translates to:
  /// **'My referrals'**
  String get rfMyReferrals;

  /// No description provided for @rfMineEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not asked for any referral.'**
  String get rfMineEmpty;

  /// No description provided for @rfAskedPerson.
  ///
  /// In en, this message translates to:
  /// **'Asked: {name}'**
  String rfAskedPerson(String name);

  /// No description provided for @rfWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get rfWithdraw;

  /// No description provided for @rfStatusRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get rfStatusRequested;

  /// No description provided for @rfStatusReferred.
  ///
  /// In en, this message translates to:
  /// **'Referred'**
  String get rfStatusReferred;

  /// No description provided for @rfStatusInterview.
  ///
  /// In en, this message translates to:
  /// **'Interview'**
  String get rfStatusInterview;

  /// No description provided for @rfStatusOffer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get rfStatusOffer;

  /// No description provided for @rfStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get rfStatusRejected;

  /// No description provided for @rfStatusWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get rfStatusWithdrawn;

  /// No description provided for @rfStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get rfStatusDeclined;

  /// No description provided for @rfInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Referral requests'**
  String get rfInboxTitle;

  /// No description provided for @rfInboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests yet.'**
  String get rfInboxEmpty;

  /// No description provided for @rfForPost.
  ///
  /// In en, this message translates to:
  /// **'For: {title}'**
  String rfForPost(String title);

  /// No description provided for @rfOpenResume.
  ///
  /// In en, this message translates to:
  /// **'Open resume'**
  String get rfOpenResume;

  /// No description provided for @rfMoveReferred.
  ///
  /// In en, this message translates to:
  /// **'I referred them'**
  String get rfMoveReferred;

  /// No description provided for @rfMoveDeclined.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get rfMoveDeclined;

  /// No description provided for @rfMoveInterview.
  ///
  /// In en, this message translates to:
  /// **'Interview started'**
  String get rfMoveInterview;

  /// No description provided for @rfMoveOffer.
  ///
  /// In en, this message translates to:
  /// **'Got an offer'**
  String get rfMoveOffer;

  /// No description provided for @rfMoveRejected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get rfMoveRejected;

  /// No description provided for @rfPlacementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Placements'**
  String get rfPlacementsTitle;

  /// No description provided for @rfPlacementsHelp.
  ///
  /// In en, this message translates to:
  /// **'Only verified placements are counted.'**
  String get rfPlacementsHelp;

  /// No description provided for @rfPlacementsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting.'**
  String get rfPlacementsEmpty;

  /// No description provided for @rfVia.
  ///
  /// In en, this message translates to:
  /// **'via {name}'**
  String rfVia(String name);

  /// No description provided for @rfCreatePlacement.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get rfCreatePlacement;

  /// No description provided for @rfVerifyPlacement.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get rfVerifyPlacement;

  /// No description provided for @hubOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get hubOpportunities;

  /// No description provided for @hubMyReferrals.
  ///
  /// In en, this message translates to:
  /// **'My referrals'**
  String get hubMyReferrals;

  /// No description provided for @hubReferralInbox.
  ///
  /// In en, this message translates to:
  /// **'Referral requests'**
  String get hubReferralInbox;

  /// No description provided for @hubOppModeration.
  ///
  /// In en, this message translates to:
  /// **'Review opportunities'**
  String get hubOppModeration;

  /// No description provided for @hubPlacements.
  ///
  /// In en, this message translates to:
  /// **'Placements'**
  String get hubPlacements;

  /// No description provided for @hubOppSettings.
  ///
  /// In en, this message translates to:
  /// **'Who can post'**
  String get hubOppSettings;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get navOpportunities;

  /// No description provided for @navForum.
  ///
  /// In en, this message translates to:
  /// **'Forum'**
  String get navForum;

  /// No description provided for @navReferrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get navReferrals;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get navDarkMode;

  /// No description provided for @dashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here is what is happening on your network.'**
  String get dashSubtitle;

  /// No description provided for @dashStrength.
  ///
  /// In en, this message translates to:
  /// **'Profile strength'**
  String get dashStrength;

  /// No description provided for @dashComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get dashComplete;

  /// No description provided for @dashOpenReferrals.
  ///
  /// In en, this message translates to:
  /// **'Open referrals'**
  String get dashOpenReferrals;

  /// No description provided for @dashOpenOpps.
  ///
  /// In en, this message translates to:
  /// **'Open opportunities'**
  String get dashOpenOpps;

  /// No description provided for @dashLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest opportunities'**
  String get dashLatest;

  /// No description provided for @dashSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get dashSeeAll;

  /// No description provided for @dashQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get dashQuick;

  /// No description provided for @dashStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff tools'**
  String get dashStaff;

  /// No description provided for @dashNoOpps.
  ///
  /// In en, this message translates to:
  /// **'No opportunities yet.'**
  String get dashNoOpps;

  /// No description provided for @dashYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get dashYou;

  /// No description provided for @pfAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get pfAbout;

  /// No description provided for @pfStrength.
  ///
  /// In en, this message translates to:
  /// **'Profile strength'**
  String get pfStrength;

  /// No description provided for @pfVerifiedMember.
  ///
  /// In en, this message translates to:
  /// **'Verified member'**
  String get pfVerifiedMember;

  /// No description provided for @pfAddInfo.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get pfAddInfo;

  /// No description provided for @pfLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get pfLocation;

  /// No description provided for @pfContactLinks.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get pfContactLinks;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @offersTitle.
  ///
  /// In en, this message translates to:
  /// **'What I offer'**
  String get offersTitle;

  /// No description provided for @offersHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose what students may ask you for. You can change this at any time.'**
  String get offersHelp;

  /// No description provided for @offerReferrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get offerReferrals;

  /// No description provided for @offerReferralsSub.
  ///
  /// In en, this message translates to:
  /// **'Students may ask you to refer them for a role.'**
  String get offerReferralsSub;

  /// No description provided for @offerMeetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get offerMeetings;

  /// No description provided for @offerMeetingsSub.
  ///
  /// In en, this message translates to:
  /// **'Students may ask you for a short meeting.'**
  String get offerMeetingsSub;

  /// No description provided for @offerMentoring.
  ///
  /// In en, this message translates to:
  /// **'Mentoring'**
  String get offerMentoring;

  /// No description provided for @offerMentoringSub.
  ///
  /// In en, this message translates to:
  /// **'Ongoing guidance for a few students.'**
  String get offerMentoringSub;

  /// No description provided for @offerResumeReview.
  ///
  /// In en, this message translates to:
  /// **'Resume review'**
  String get offerResumeReview;

  /// No description provided for @offerResumeReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Look over a student\'s CV or statement of purpose.'**
  String get offerResumeReviewSub;

  /// No description provided for @offerTalks.
  ///
  /// In en, this message translates to:
  /// **'Give talks'**
  String get offerTalks;

  /// No description provided for @offerTalksSub.
  ///
  /// In en, this message translates to:
  /// **'Speak at events organised by OCSAR.'**
  String get offerTalksSub;

  /// No description provided for @offersSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get offersSave;

  /// No description provided for @offersSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get offersSaved;

  /// No description provided for @hubOffers.
  ///
  /// In en, this message translates to:
  /// **'What I offer'**
  String get hubOffers;

  /// No description provided for @hubOffersSub.
  ///
  /// In en, this message translates to:
  /// **'Referrals, meetings, mentoring'**
  String get hubOffersSub;

  /// No description provided for @scamTitle.
  ///
  /// In en, this message translates to:
  /// **'Scam keywords'**
  String get scamTitle;

  /// No description provided for @scamHelp.
  ///
  /// In en, this message translates to:
  /// **'Words that raise a post\'s scam score. Each is a case-insensitive pattern. The weights are fixed.'**
  String get scamHelp;

  /// No description provided for @scamSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get scamSignal;

  /// No description provided for @scamPattern.
  ///
  /// In en, this message translates to:
  /// **'Keyword or pattern'**
  String get scamPattern;

  /// No description provided for @scamAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get scamAdd;

  /// No description provided for @scamDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get scamDelete;

  /// No description provided for @scamUpfrontFee.
  ///
  /// In en, this message translates to:
  /// **'Upfront fee'**
  String get scamUpfrontFee;

  /// No description provided for @scamChatApp.
  ///
  /// In en, this message translates to:
  /// **'Chat app only'**
  String get scamChatApp;

  /// No description provided for @scamSensitive.
  ///
  /// In en, this message translates to:
  /// **'Sensitive data'**
  String get scamSensitive;

  /// No description provided for @scamPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get scamPressure;

  /// No description provided for @scamTooGood.
  ///
  /// In en, this message translates to:
  /// **'Too good to be true'**
  String get scamTooGood;

  /// No description provided for @scamErrPattern.
  ///
  /// In en, this message translates to:
  /// **'That pattern is not valid. Use 2 to 300 characters and a valid regular expression.'**
  String get scamErrPattern;

  /// No description provided for @hubScam.
  ///
  /// In en, this message translates to:
  /// **'Scam keywords'**
  String get hubScam;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get notifEmpty;

  /// No description provided for @notifMarkAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notifMarkAll;

  /// No description provided for @evTitle.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get evTitle;

  /// No description provided for @evUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get evUpcoming;

  /// No description provided for @evPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get evPast;

  /// No description provided for @evEmpty.
  ///
  /// In en, this message translates to:
  /// **'No events here yet.'**
  String get evEmpty;

  /// No description provided for @evGoing.
  ///
  /// In en, this message translates to:
  /// **'I\'m going'**
  String get evGoing;

  /// No description provided for @evNotGoing.
  ///
  /// In en, this message translates to:
  /// **'Cancel my seat'**
  String get evNotGoing;

  /// No description provided for @evFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get evFull;

  /// No description provided for @evCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get evCancelled;

  /// No description provided for @evJoinLink.
  ///
  /// In en, this message translates to:
  /// **'Join link'**
  String get evJoinLink;

  /// No description provided for @evNew.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get evNew;

  /// No description provided for @evCancelEvent.
  ///
  /// In en, this message translates to:
  /// **'Cancel event'**
  String get evCancelEvent;

  /// No description provided for @evFormTitle.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get evFormTitle;

  /// No description provided for @evFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get evFieldTitle;

  /// No description provided for @evFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get evFieldDescription;

  /// No description provided for @evFieldVenue.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get evFieldVenue;

  /// No description provided for @evFieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get evFieldCity;

  /// No description provided for @evFieldUrl.
  ///
  /// In en, this message translates to:
  /// **'Online link (optional)'**
  String get evFieldUrl;

  /// No description provided for @evFieldCapacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity (optional)'**
  String get evFieldCapacity;

  /// No description provided for @evStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get evStarts;

  /// No description provided for @evEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get evEnds;

  /// No description provided for @evCreate.
  ///
  /// In en, this message translates to:
  /// **'Create event'**
  String get evCreate;

  /// No description provided for @evCreated.
  ///
  /// In en, this message translates to:
  /// **'Event created.'**
  String get evCreated;

  /// No description provided for @evIssueTitle.
  ///
  /// In en, this message translates to:
  /// **'The title must be 4 to 200 characters.'**
  String get evIssueTitle;

  /// No description provided for @evIssueTime.
  ///
  /// In en, this message translates to:
  /// **'Pick a start in the future and an end after it.'**
  String get evIssueTime;

  /// No description provided for @evIssueCapacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity must be between 1 and 10000.'**
  String get evIssueCapacity;

  /// No description provided for @evIssueLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with https://'**
  String get evIssueLink;

  /// No description provided for @anTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get anTitle;

  /// No description provided for @anEmpty.
  ///
  /// In en, this message translates to:
  /// **'No announcements right now.'**
  String get anEmpty;

  /// No description provided for @anPost.
  ///
  /// In en, this message translates to:
  /// **'Post announcement'**
  String get anPost;

  /// No description provided for @anFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get anFieldTitle;

  /// No description provided for @anFieldBody.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get anFieldBody;

  /// No description provided for @anPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted. Every active member got a notification.'**
  String get anPosted;

  /// No description provided for @anDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get anDelete;

  /// No description provided for @imTitle.
  ///
  /// In en, this message translates to:
  /// **'Impact dashboard'**
  String get imTitle;

  /// No description provided for @imHelp.
  ///
  /// In en, this message translates to:
  /// **'Totals only, no names. Placements count only after staff have verified them.'**
  String get imHelp;

  /// No description provided for @imMembers.
  ///
  /// In en, this message translates to:
  /// **'Active members'**
  String get imMembers;

  /// No description provided for @imNew.
  ///
  /// In en, this message translates to:
  /// **'New members'**
  String get imNew;

  /// No description provided for @imPlacements.
  ///
  /// In en, this message translates to:
  /// **'Verified placements'**
  String get imPlacements;

  /// No description provided for @imOpps.
  ///
  /// In en, this message translates to:
  /// **'Open opportunities'**
  String get imOpps;

  /// No description provided for @imReferrals.
  ///
  /// In en, this message translates to:
  /// **'Referral requests'**
  String get imReferrals;

  /// No description provided for @imQuestions.
  ///
  /// In en, this message translates to:
  /// **'Forum questions'**
  String get imQuestions;

  /// No description provided for @imEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get imEvents;

  /// No description provided for @imRsvps.
  ///
  /// In en, this message translates to:
  /// **'Event sign-ups'**
  String get imRsvps;

  /// No description provided for @imByStatus.
  ///
  /// In en, this message translates to:
  /// **'Referrals by status'**
  String get imByStatus;

  /// No description provided for @imNoReferrals.
  ///
  /// In en, this message translates to:
  /// **'No referral requests yet.'**
  String get imNoReferrals;

  /// No description provided for @hubEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get hubEvents;

  /// No description provided for @hubEventsSub.
  ///
  /// In en, this message translates to:
  /// **'Meet the community'**
  String get hubEventsSub;

  /// No description provided for @hubAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get hubAnnouncements;

  /// No description provided for @hubAnnouncementsSub.
  ///
  /// In en, this message translates to:
  /// **'News from OCSAR'**
  String get hubAnnouncementsSub;

  /// No description provided for @hubImpact.
  ///
  /// In en, this message translates to:
  /// **'Impact dashboard'**
  String get hubImpact;

  /// No description provided for @hubImpactSub.
  ///
  /// In en, this message translates to:
  /// **'Verified outcomes and activity'**
  String get hubImpactSub;

  /// No description provided for @evSpotsLeft.
  ///
  /// In en, this message translates to:
  /// **'{n} spots left'**
  String evSpotsLeft(int n);

  /// No description provided for @evGoingCount.
  ///
  /// In en, this message translates to:
  /// **'{n} going'**
  String evGoingCount(int n);

  /// No description provided for @imDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Last {n} days'**
  String imDaysLabel(int n);

  /// No description provided for @mtTitle.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get mtTitle;

  /// No description provided for @mtAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask for a meeting'**
  String get mtAsk;

  /// No description provided for @mtEmpty.
  ///
  /// In en, this message translates to:
  /// **'No meetings yet. Ask an alumnus for a meeting.'**
  String get mtEmpty;

  /// No description provided for @mtStatusRequested.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a time'**
  String get mtStatusRequested;

  /// No description provided for @mtStatusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get mtStatusScheduled;

  /// No description provided for @mtStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get mtStatusCompleted;

  /// No description provided for @mtStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get mtStatusCancelled;

  /// No description provided for @mtStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get mtStatusDeclined;

  /// No description provided for @mtKindOfficeHour.
  ///
  /// In en, this message translates to:
  /// **'Office hour'**
  String get mtKindOfficeHour;

  /// No description provided for @mtKindMock.
  ///
  /// In en, this message translates to:
  /// **'Mock interview'**
  String get mtKindMock;

  /// No description provided for @mtKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get mtKindOther;

  /// No description provided for @mtWith.
  ///
  /// In en, this message translates to:
  /// **'With {name}'**
  String mtWith(String name);

  /// No description provided for @mtOffers.
  ///
  /// In en, this message translates to:
  /// **'Offered times'**
  String get mtOffers;

  /// No description provided for @mtNoOffers.
  ///
  /// In en, this message translates to:
  /// **'No time offered yet. Offer one.'**
  String get mtNoOffers;

  /// No description provided for @mtOfferedByYou.
  ///
  /// In en, this message translates to:
  /// **'You offered'**
  String get mtOfferedByYou;

  /// No description provided for @mtOfferedByThem.
  ///
  /// In en, this message translates to:
  /// **'They offered'**
  String get mtOfferedByThem;

  /// No description provided for @mtAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get mtAccept;

  /// No description provided for @mtDeclineOffer.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get mtDeclineOffer;

  /// No description provided for @mtWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get mtWithdraw;

  /// No description provided for @mtOfferTime.
  ///
  /// In en, this message translates to:
  /// **'Offer a time'**
  String get mtOfferTime;

  /// No description provided for @mtDeclineRequest.
  ///
  /// In en, this message translates to:
  /// **'Decline request'**
  String get mtDeclineRequest;

  /// No description provided for @mtCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel meeting'**
  String get mtCancel;

  /// No description provided for @mtDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get mtDone;

  /// No description provided for @mtMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String mtMinutes(int n);

  /// No description provided for @mtFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for a meeting'**
  String get mtFormTitle;

  /// No description provided for @mtWho.
  ///
  /// In en, this message translates to:
  /// **'Who do you want to ask?'**
  String get mtWho;

  /// No description provided for @mtNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No alumni are offering meetings right now. Please check again later.'**
  String get mtNoCandidates;

  /// No description provided for @mtTopic.
  ///
  /// In en, this message translates to:
  /// **'What is it about?'**
  String get mtTopic;

  /// No description provided for @mtMessage.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get mtMessage;

  /// No description provided for @mtTimes.
  ///
  /// In en, this message translates to:
  /// **'Times that suit you (optional, up to 3)'**
  String get mtTimes;

  /// No description provided for @mtAddTime.
  ///
  /// In en, this message translates to:
  /// **'Add a time'**
  String get mtAddTime;

  /// No description provided for @mtSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get mtSend;

  /// No description provided for @mtSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent. The alumnus will reply with a time.'**
  String get mtSent;

  /// No description provided for @mtPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick date and time'**
  String get mtPickDate;

  /// No description provided for @mtDuration.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get mtDuration;

  /// No description provided for @mtTimeNote.
  ///
  /// In en, this message translates to:
  /// **'Note: a link or a place (optional)'**
  String get mtTimeNote;

  /// No description provided for @mtOfferSend.
  ///
  /// In en, this message translates to:
  /// **'Send offer'**
  String get mtOfferSend;

  /// No description provided for @mtDialogCancel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get mtDialogCancel;

  /// No description provided for @mtIssueCandidate.
  ///
  /// In en, this message translates to:
  /// **'Choose who to ask.'**
  String get mtIssueCandidate;

  /// No description provided for @mtIssueTopic.
  ///
  /// In en, this message translates to:
  /// **'The topic must be 4 to 200 characters.'**
  String get mtIssueTopic;

  /// No description provided for @mtIssueMessage.
  ///
  /// In en, this message translates to:
  /// **'The message is too long (500 characters at most).'**
  String get mtIssueMessage;

  /// No description provided for @mtIssueTime.
  ///
  /// In en, this message translates to:
  /// **'Each time must be from 15 minutes to 60 days from now.'**
  String get mtIssueTime;

  /// No description provided for @mtIssueTooMany.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 3 times.'**
  String get mtIssueTooMany;

  /// No description provided for @mtErrTime.
  ///
  /// In en, this message translates to:
  /// **'That time is not valid. Choose a time from 15 minutes to 60 days ahead.'**
  String get mtErrTime;

  /// No description provided for @mtErrOverlap.
  ///
  /// In en, this message translates to:
  /// **'One of you already has a meeting at that time.'**
  String get mtErrOverlap;

  /// No description provided for @hubMeetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get hubMeetings;

  /// No description provided for @hubMeetingsSub.
  ///
  /// In en, this message translates to:
  /// **'Ask for or offer a time'**
  String get hubMeetingsSub;

  /// No description provided for @mtReminderNote.
  ///
  /// In en, this message translates to:
  /// **'You get a notification 1 hour before a meeting.'**
  String get mtReminderNote;

  /// No description provided for @mtSearch.
  ///
  /// In en, this message translates to:
  /// **'Search alumni by name or topic'**
  String get mtSearch;

  /// No description provided for @mtNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No alumnus matches your search.'**
  String get mtNoMatch;

  /// No description provided for @bizTitle.
  ///
  /// In en, this message translates to:
  /// **'Member businesses'**
  String get bizTitle;

  /// No description provided for @bizNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Listed by a member, not verified by OCSAR'**
  String get bizNotVerified;

  /// No description provided for @bizCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get bizCategories;

  /// No description provided for @bizAllListings.
  ///
  /// In en, this message translates to:
  /// **'All listings'**
  String get bizAllListings;

  /// No description provided for @bizNewListings.
  ///
  /// In en, this message translates to:
  /// **'New listings'**
  String get bizNewListings;

  /// No description provided for @bizEmpty.
  ///
  /// In en, this message translates to:
  /// **'No listings here yet.'**
  String get bizEmpty;

  /// No description provided for @bizSearch.
  ///
  /// In en, this message translates to:
  /// **'Search businesses'**
  String get bizSearch;

  /// No description provided for @bizCityFilter.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get bizCityFilter;

  /// No description provided for @bizAdd.
  ///
  /// In en, this message translates to:
  /// **'List my business'**
  String get bizAdd;

  /// No description provided for @bizMine.
  ///
  /// In en, this message translates to:
  /// **'My businesses'**
  String get bizMine;

  /// No description provided for @bizMemberStudent.
  ///
  /// In en, this message translates to:
  /// **'Member: student'**
  String get bizMemberStudent;

  /// No description provided for @bizMemberAlumnus.
  ///
  /// In en, this message translates to:
  /// **'Member: alumnus'**
  String get bizMemberAlumnus;

  /// No description provided for @bizLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'You are leaving the app'**
  String get bizLeaveTitle;

  /// No description provided for @bizLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'OCSAR does not check or guarantee this business.'**
  String get bizLeaveBody;

  /// No description provided for @bizLeaveHost.
  ///
  /// In en, this message translates to:
  /// **'Website: {host}'**
  String bizLeaveHost(String host);

  /// No description provided for @bizOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get bizOpen;

  /// No description provided for @bizCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get bizCancel;

  /// No description provided for @bizDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get bizDetails;

  /// No description provided for @bizOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get bizOpenLink;

  /// No description provided for @bizShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get bizShare;

  /// No description provided for @bizReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get bizReport;

  /// No description provided for @bizContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get bizContact;

  /// No description provided for @bizShareText.
  ///
  /// In en, this message translates to:
  /// **'{name} on the BRACU platform: {link}'**
  String bizShareText(String name, String link);

  /// No description provided for @bizPostTitle.
  ///
  /// In en, this message translates to:
  /// **'List your business'**
  String get bizPostTitle;

  /// No description provided for @bizEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get bizEditTitle;

  /// No description provided for @bizFName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get bizFName;

  /// No description provided for @bizFCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get bizFCategory;

  /// No description provided for @bizFShort.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get bizFShort;

  /// No description provided for @bizFDetails.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get bizFDetails;

  /// No description provided for @bizFLink.
  ///
  /// In en, this message translates to:
  /// **'Link to your website or page'**
  String get bizFLink;

  /// No description provided for @bizFCity.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get bizFCity;

  /// No description provided for @bizFEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact email (optional)'**
  String get bizFEmail;

  /// No description provided for @bizFPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone (optional)'**
  String get bizFPhone;

  /// No description provided for @bizFShowContact.
  ///
  /// In en, this message translates to:
  /// **'Show my contact details to members'**
  String get bizFShowContact;

  /// No description provided for @bizFLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo (PNG or JPG, up to 2 MB)'**
  String get bizFLogo;

  /// No description provided for @bizFLogoPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a logo'**
  String get bizFLogoPick;

  /// No description provided for @bizFLogoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove logo'**
  String get bizFLogoRemove;

  /// No description provided for @bizFPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get bizFPreview;

  /// No description provided for @bizFReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Staff review your listing before it appears.'**
  String get bizFReviewNote;

  /// No description provided for @bizFSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send for review'**
  String get bizFSubmit;

  /// No description provided for @bizFSaved.
  ///
  /// In en, this message translates to:
  /// **'Sent. Staff will review it before it appears.'**
  String get bizFSaved;

  /// No description provided for @bizStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for review'**
  String get bizStatusPending;

  /// No description provided for @bizStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get bizStatusApproved;

  /// No description provided for @bizStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get bizStatusRejected;

  /// No description provided for @bizStatusFlagged.
  ///
  /// In en, this message translates to:
  /// **'Under review (reported)'**
  String get bizStatusFlagged;

  /// No description provided for @bizStatusHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get bizStatusHidden;

  /// No description provided for @bizRejectedWhy.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String bizRejectedWhy(String reason);

  /// No description provided for @bizEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get bizEdit;

  /// No description provided for @bizHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get bizHide;

  /// No description provided for @bizUnhide.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get bizUnhide;

  /// No description provided for @bizDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bizDelete;

  /// No description provided for @bizDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this listing?'**
  String get bizDeleteConfirm;

  /// No description provided for @bizVisits.
  ///
  /// In en, this message translates to:
  /// **'{n} visits'**
  String bizVisits(int n);

  /// No description provided for @bizMineEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no listings yet.'**
  String get bizMineEmpty;

  /// No description provided for @bizReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this listing'**
  String get bizReportTitle;

  /// No description provided for @bizReasonScam.
  ///
  /// In en, this message translates to:
  /// **'Scam'**
  String get bizReasonScam;

  /// No description provided for @bizReasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive'**
  String get bizReasonOffensive;

  /// No description provided for @bizReasonWrongLink.
  ///
  /// In en, this message translates to:
  /// **'Wrong or broken link'**
  String get bizReasonWrongLink;

  /// No description provided for @bizReasonNotBusiness.
  ///
  /// In en, this message translates to:
  /// **'Not a business'**
  String get bizReasonNotBusiness;

  /// No description provided for @bizReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get bizReasonOther;

  /// No description provided for @bizReportDetail.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get bizReportDetail;

  /// No description provided for @bizReportSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get bizReportSend;

  /// No description provided for @bizReportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks. Staff will look at it.'**
  String get bizReportSent;

  /// No description provided for @bizModTitle.
  ///
  /// In en, this message translates to:
  /// **'Review listings'**
  String get bizModTitle;

  /// No description provided for @bizModEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review.'**
  String get bizModEmpty;

  /// No description provided for @bizApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get bizApprove;

  /// No description provided for @bizReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get bizReject;

  /// No description provided for @bizHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get bizHold;

  /// No description provided for @bizCheckLink.
  ///
  /// In en, this message translates to:
  /// **'Check link'**
  String get bizCheckLink;

  /// No description provided for @bizRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (shown to the owner)'**
  String get bizRejectReason;

  /// No description provided for @bizOwnerBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String bizOwnerBy(String name);

  /// No description provided for @bizReportCount.
  ///
  /// In en, this message translates to:
  /// **'{n} reports'**
  String bizReportCount(int n);

  /// No description provided for @bizFlagged.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get bizFlagged;

  /// No description provided for @bizCatTitle.
  ///
  /// In en, this message translates to:
  /// **'Business categories'**
  String get bizCatTitle;

  /// No description provided for @bizCatAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a category'**
  String get bizCatAdd;

  /// No description provided for @bizCatName.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get bizCatName;

  /// No description provided for @bizCatRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get bizCatRename;

  /// No description provided for @bizCatDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get bizCatDisable;

  /// No description provided for @bizCatEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get bizCatEnable;

  /// No description provided for @bizCatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bizCatDelete;

  /// No description provided for @bizCatUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get bizCatUp;

  /// No description provided for @bizCatDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get bizCatDown;

  /// No description provided for @bizCatDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get bizCatDisabled;

  /// No description provided for @bizIssueCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category.'**
  String get bizIssueCategory;

  /// No description provided for @bizIssueName.
  ///
  /// In en, this message translates to:
  /// **'The name must be 2 to 120 characters.'**
  String get bizIssueName;

  /// No description provided for @bizIssueShort.
  ///
  /// In en, this message translates to:
  /// **'The short description must be 10 to 280 characters.'**
  String get bizIssueShort;

  /// No description provided for @bizIssueDetails.
  ///
  /// In en, this message translates to:
  /// **'The details are too long (2000 characters at most).'**
  String get bizIssueDetails;

  /// No description provided for @bizIssueLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with https:// and be the real address of a website or page (no short links, no IP addresses).'**
  String get bizIssueLink;

  /// No description provided for @bizIssueCity.
  ///
  /// In en, this message translates to:
  /// **'The city is too long.'**
  String get bizIssueCity;

  /// No description provided for @bizIssueEmail.
  ///
  /// In en, this message translates to:
  /// **'That email does not look right.'**
  String get bizIssueEmail;

  /// No description provided for @bizIssuePhone.
  ///
  /// In en, this message translates to:
  /// **'That phone number does not look right.'**
  String get bizIssuePhone;

  /// No description provided for @bizIssueContact.
  ///
  /// In en, this message translates to:
  /// **'Add an email or a phone number to show.'**
  String get bizIssueContact;

  /// No description provided for @bizErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You cannot do that.'**
  String get bizErrNotAllowed;

  /// No description provided for @bizErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'This listing is gone.'**
  String get bizErrNotFound;

  /// No description provided for @bizErrLimit.
  ///
  /// In en, this message translates to:
  /// **'You reached a limit: 3 listings, and 5 new ones a day.'**
  String get bizErrLimit;

  /// No description provided for @bizErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Try again.'**
  String get bizErrNetwork;

  /// No description provided for @bizErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get bizErrUnknown;

  /// No description provided for @bizErrLogo.
  ///
  /// In en, this message translates to:
  /// **'The logo must be a PNG or JPG up to 2 MB.'**
  String get bizErrLogo;

  /// No description provided for @bizErrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already reported this listing.'**
  String get bizErrDuplicate;

  /// No description provided for @bizErrInUse.
  ///
  /// In en, this message translates to:
  /// **'A category with listings can only be disabled.'**
  String get bizErrInUse;

  /// No description provided for @bizErrReason.
  ///
  /// In en, this message translates to:
  /// **'Please write a reason (at least 3 characters).'**
  String get bizErrReason;

  /// No description provided for @bizErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check the form.'**
  String get bizErrInvalid;

  /// No description provided for @hubBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get hubBusiness;

  /// No description provided for @hubBusinessSub.
  ///
  /// In en, this message translates to:
  /// **'Businesses run by members'**
  String get hubBusinessSub;

  /// No description provided for @hubBizReview.
  ///
  /// In en, this message translates to:
  /// **'Review business listings'**
  String get hubBizReview;

  /// No description provided for @hubBizCats.
  ///
  /// In en, this message translates to:
  /// **'Business categories'**
  String get hubBizCats;

  /// No description provided for @bizClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get bizClose;

  /// No description provided for @bizMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get bizMore;

  /// No description provided for @hubClasses.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get hubClasses;

  /// No description provided for @hubClassesSub.
  ///
  /// In en, this message translates to:
  /// **'Join a class or teach one'**
  String get hubClassesSub;

  /// No description provided for @hubTeacherReview.
  ///
  /// In en, this message translates to:
  /// **'Review teacher requests'**
  String get hubTeacherReview;

  /// No description provided for @clsTitle.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get clsTitle;

  /// No description provided for @clsJoin.
  ///
  /// In en, this message translates to:
  /// **'Join a class'**
  String get clsJoin;

  /// No description provided for @clsTeaching.
  ///
  /// In en, this message translates to:
  /// **'Teaching'**
  String get clsTeaching;

  /// No description provided for @clsEnrolled.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get clsEnrolled;

  /// No description provided for @clsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create class'**
  String get clsCreate;

  /// No description provided for @clsEmptyEnrolled.
  ///
  /// In en, this message translates to:
  /// **'You have not joined a class yet.'**
  String get clsEmptyEnrolled;

  /// No description provided for @clsEmptyEnrolledMsg.
  ///
  /// In en, this message translates to:
  /// **'Ask your teacher for the 8-character code.'**
  String get clsEmptyEnrolledMsg;

  /// No description provided for @clsEmptyTeaching.
  ///
  /// In en, this message translates to:
  /// **'You are not teaching a class.'**
  String get clsEmptyTeaching;

  /// No description provided for @clsCodeHint.
  ///
  /// In en, this message translates to:
  /// **'8-character code'**
  String get clsCodeHint;

  /// No description provided for @clsJoinBtn.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get clsJoinBtn;

  /// No description provided for @clsJoined.
  ///
  /// In en, this message translates to:
  /// **'You joined the class.'**
  String get clsJoined;

  /// No description provided for @clsErrInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'That code did not work. Check it and try again.'**
  String get clsErrInvalidCode;

  /// No description provided for @clsErrTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong codes. Try again in an hour.'**
  String get clsErrTooMany;

  /// No description provided for @clsErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do that.'**
  String get clsErrNotAllowed;

  /// No description provided for @clsErrNotFound.
  ///
  /// In en, this message translates to:
  /// **'This class was not found.'**
  String get clsErrNotFound;

  /// No description provided for @clsErrArchived.
  ///
  /// In en, this message translates to:
  /// **'This class is archived and read-only.'**
  String get clsErrArchived;

  /// No description provided for @clsErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Try again.'**
  String get clsErrNetwork;

  /// No description provided for @clsErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get clsErrUnknown;

  /// No description provided for @clsErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check what you entered.'**
  String get clsErrInvalid;

  /// No description provided for @clsErrLink.
  ///
  /// In en, this message translates to:
  /// **'Use a link that starts with https://'**
  String get clsErrLink;

  /// No description provided for @clsErrFile.
  ///
  /// In en, this message translates to:
  /// **'This file cannot be used. Please choose another file.'**
  String get clsErrFile;

  /// No description provided for @clsErrAlreadyRequested.
  ///
  /// In en, this message translates to:
  /// **'You already have a request waiting.'**
  String get clsErrAlreadyRequested;

  /// No description provided for @clsErrReason.
  ///
  /// In en, this message translates to:
  /// **'Give a reason of at least 3 characters.'**
  String get clsErrReason;

  /// No description provided for @clsCourseCode.
  ///
  /// In en, this message translates to:
  /// **'Course code (for example CSE111)'**
  String get clsCourseCode;

  /// No description provided for @clsCourseTitle.
  ///
  /// In en, this message translates to:
  /// **'Course title'**
  String get clsCourseTitle;

  /// No description provided for @clsSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get clsSection;

  /// No description provided for @clsTerm.
  ///
  /// In en, this message translates to:
  /// **'Term (for example Spring 2027)'**
  String get clsTerm;

  /// No description provided for @clsTabAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get clsTabAnnouncements;

  /// No description provided for @clsTabMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get clsTabMaterials;

  /// No description provided for @clsTabPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get clsTabPeople;

  /// No description provided for @clsNoAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'No announcements yet.'**
  String get clsNoAnnouncements;

  /// No description provided for @clsNoMaterials.
  ///
  /// In en, this message translates to:
  /// **'No materials yet.'**
  String get clsNoMaterials;

  /// No description provided for @clsPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get clsPost;

  /// No description provided for @clsNewAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'New announcement'**
  String get clsNewAnnouncement;

  /// No description provided for @clsAnnTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get clsAnnTitle;

  /// No description provided for @clsAnnBody.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get clsAnnBody;

  /// No description provided for @clsPinned.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get clsPinned;

  /// No description provided for @clsAddMaterial.
  ///
  /// In en, this message translates to:
  /// **'Add material'**
  String get clsAddMaterial;

  /// No description provided for @clsMatTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get clsMatTitle;

  /// No description provided for @clsMatKindFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get clsMatKindFile;

  /// No description provided for @clsMatKindLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get clsMatKindLink;

  /// No description provided for @clsMatKindText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get clsMatKindText;

  /// No description provided for @clsMatLink.
  ///
  /// In en, this message translates to:
  /// **'Link (https)'**
  String get clsMatLink;

  /// No description provided for @clsMatText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get clsMatText;

  /// No description provided for @clsMatTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic (optional)'**
  String get clsMatTopic;

  /// No description provided for @clsMatPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish now'**
  String get clsMatPublish;

  /// No description provided for @clsPickFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get clsPickFile;

  /// No description provided for @clsPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get clsPublish;

  /// No description provided for @clsUnpublish.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get clsUnpublish;

  /// No description provided for @clsDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get clsDraft;

  /// No description provided for @clsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get clsOpen;

  /// No description provided for @clsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get clsDelete;

  /// No description provided for @clsJoinCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Join code: {code}'**
  String clsJoinCodeLabel(String code);

  /// No description provided for @clsJoinOn.
  ///
  /// In en, this message translates to:
  /// **'Students can join with the code'**
  String get clsJoinOn;

  /// No description provided for @clsResetCode.
  ///
  /// In en, this message translates to:
  /// **'New code'**
  String get clsResetCode;

  /// No description provided for @clsArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive class'**
  String get clsArchive;

  /// No description provided for @clsArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'An archived class becomes read-only.'**
  String get clsArchiveBody;

  /// No description provided for @clsLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave class'**
  String get clsLeave;

  /// No description provided for @clsLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'You can join again with the code.'**
  String get clsLeaveBody;

  /// No description provided for @clsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get clsRemove;

  /// No description provided for @clsRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the class?'**
  String clsRemoveBody(String name);

  /// No description provided for @clsRoleTeacher.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get clsRoleTeacher;

  /// No description provided for @clsRoleTa.
  ///
  /// In en, this message translates to:
  /// **'Teaching assistant'**
  String get clsRoleTa;

  /// No description provided for @clsRoleStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get clsRoleStudent;

  /// No description provided for @clsArchivedBanner.
  ///
  /// In en, this message translates to:
  /// **'Archived: read-only'**
  String get clsArchivedBanner;

  /// No description provided for @clsUnread.
  ///
  /// In en, this message translates to:
  /// **'{n} new'**
  String clsUnread(int n);

  /// No description provided for @clsTeacherLine.
  ///
  /// In en, this message translates to:
  /// **'Teacher: {name}'**
  String clsTeacherLine(String name);

  /// No description provided for @clsRequestTeacher.
  ///
  /// In en, this message translates to:
  /// **'Become a teacher'**
  String get clsRequestTeacher;

  /// No description provided for @clsRequestBody.
  ///
  /// In en, this message translates to:
  /// **'Staff approve every teacher. Tell us a little about yourself.'**
  String get clsRequestBody;

  /// No description provided for @clsRequestNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get clsRequestNote;

  /// No description provided for @clsRequestSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get clsRequestSend;

  /// No description provided for @clsRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Your request is waiting for staff.'**
  String get clsRequestPending;

  /// No description provided for @clsRequestApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved. You can create classes.'**
  String get clsRequestApproved;

  /// No description provided for @clsRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Not approved: {reason}'**
  String clsRequestRejected(String reason);

  /// No description provided for @clsStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Teacher requests'**
  String get clsStaffTitle;

  /// No description provided for @clsApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get clsApprove;

  /// No description provided for @clsReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get clsReject;

  /// No description provided for @clsRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get clsRejectReason;

  /// No description provided for @clsNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests waiting.'**
  String get clsNoRequests;

  /// No description provided for @clsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get clsCancel;

  /// No description provided for @clsYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get clsYes;

  /// No description provided for @clsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get clsClose;

  /// No description provided for @clsTabAssignments.
  ///
  /// In en, this message translates to:
  /// **'Assignments'**
  String get clsTabAssignments;

  /// No description provided for @clsTabExams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get clsTabExams;

  /// No description provided for @asgNew.
  ///
  /// In en, this message translates to:
  /// **'New assignment'**
  String get asgNew;

  /// No description provided for @asgEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit assignment'**
  String get asgEdit;

  /// No description provided for @asgEmpty.
  ///
  /// In en, this message translates to:
  /// **'No assignments yet.'**
  String get asgEmpty;

  /// No description provided for @asgDraftTag.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get asgDraftTag;

  /// No description provided for @asgClosedTag.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get asgClosedTag;

  /// No description provided for @asgDue.
  ///
  /// In en, this message translates to:
  /// **'Due {when}'**
  String asgDue(String when);

  /// No description provided for @asgPointsOf.
  ///
  /// In en, this message translates to:
  /// **'{n} points'**
  String asgPointsOf(String n);

  /// No description provided for @asgInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get asgInstructions;

  /// No description provided for @asgRubric.
  ///
  /// In en, this message translates to:
  /// **'Rubric'**
  String get asgRubric;

  /// No description provided for @asgAddRubric.
  ///
  /// In en, this message translates to:
  /// **'Add a rubric line'**
  String get asgAddRubric;

  /// No description provided for @asgRubricLabel.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get asgRubricLabel;

  /// No description provided for @asgRubricPoints.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get asgRubricPoints;

  /// No description provided for @asgRubricTotal.
  ///
  /// In en, this message translates to:
  /// **'Rubric total {t} of {m}'**
  String asgRubricTotal(String t, String m);

  /// No description provided for @asgFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get asgFieldTitle;

  /// No description provided for @asgFieldInstr.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get asgFieldInstr;

  /// No description provided for @asgFieldMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum points'**
  String get asgFieldMax;

  /// No description provided for @asgFieldDue.
  ///
  /// In en, this message translates to:
  /// **'Due date and time'**
  String get asgFieldDue;

  /// No description provided for @asgPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick date and time'**
  String get asgPickDate;

  /// No description provided for @asgAllowLate.
  ///
  /// In en, this message translates to:
  /// **'Allow late work'**
  String get asgAllowLate;

  /// No description provided for @asgPenalty.
  ///
  /// In en, this message translates to:
  /// **'Late penalty (percent)'**
  String get asgPenalty;

  /// No description provided for @asgResubmit.
  ///
  /// In en, this message translates to:
  /// **'Allow resubmitting'**
  String get asgResubmit;

  /// No description provided for @asgKindText.
  ///
  /// In en, this message translates to:
  /// **'Text answer'**
  String get asgKindText;

  /// No description provided for @asgKindFile.
  ///
  /// In en, this message translates to:
  /// **'File upload'**
  String get asgKindFile;

  /// No description provided for @asgKindBoth.
  ///
  /// In en, this message translates to:
  /// **'Text or file'**
  String get asgKindBoth;

  /// No description provided for @asgSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get asgSave;

  /// No description provided for @asgPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get asgPublish;

  /// No description provided for @asgClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get asgClose;

  /// No description provided for @asgDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get asgDelete;

  /// No description provided for @asgSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get asgSubmit;

  /// No description provided for @asgYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get asgYourAnswer;

  /// No description provided for @asgAddFile.
  ///
  /// In en, this message translates to:
  /// **'Add a file'**
  String get asgAddFile;

  /// No description provided for @asgFilesHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 5 files (PDF, DOCX, images, zip), 20 MB each'**
  String get asgFilesHint;

  /// No description provided for @asgReceipt.
  ///
  /// In en, this message translates to:
  /// **'Submitted at {time}, version {v}'**
  String asgReceipt(String time, int v);

  /// No description provided for @asgReceiptLate.
  ///
  /// In en, this message translates to:
  /// **'Submitted late at {time}, version {v}'**
  String asgReceiptLate(String time, int v);

  /// No description provided for @asgTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left: {t}'**
  String asgTimeLeft(String t);

  /// No description provided for @asgPastDue.
  ///
  /// In en, this message translates to:
  /// **'The deadline has passed'**
  String get asgPastDue;

  /// No description provided for @asgClosedMsg.
  ///
  /// In en, this message translates to:
  /// **'This assignment is closed.'**
  String get asgClosedMsg;

  /// No description provided for @asgGradeHidden.
  ///
  /// In en, this message translates to:
  /// **'Your grade appears here when your teacher publishes it.'**
  String get asgGradeHidden;

  /// No description provided for @asgGradeLine.
  ///
  /// In en, this message translates to:
  /// **'Grade: {points} of {max}'**
  String asgGradeLine(String points, String max);

  /// No description provided for @asgFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get asgFeedback;

  /// No description provided for @asgReturned.
  ///
  /// In en, this message translates to:
  /// **'Your teacher asked you to redo this: {note}'**
  String asgReturned(String note);

  /// No description provided for @asgGradingTitle.
  ///
  /// In en, this message translates to:
  /// **'Grading'**
  String get asgGradingTitle;

  /// No description provided for @asgNoSubmission.
  ///
  /// In en, this message translates to:
  /// **'No submission'**
  String get asgNoSubmission;

  /// No description provided for @asgPointsField.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get asgPointsField;

  /// No description provided for @asgSaveGrade.
  ///
  /// In en, this message translates to:
  /// **'Save grade'**
  String get asgSaveGrade;

  /// No description provided for @asgApplyPenalty.
  ///
  /// In en, this message translates to:
  /// **'Apply the late penalty'**
  String get asgApplyPenalty;

  /// No description provided for @asgReturn.
  ///
  /// In en, this message translates to:
  /// **'Ask for a redo'**
  String get asgReturn;

  /// No description provided for @asgPublishGrades.
  ///
  /// In en, this message translates to:
  /// **'Publish all grades'**
  String get asgPublishGrades;

  /// No description provided for @asgPublishedCount.
  ///
  /// In en, this message translates to:
  /// **'Grades published: {n}'**
  String asgPublishedCount(int n);

  /// No description provided for @asgPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get asgPrev;

  /// No description provided for @asgNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get asgNext;

  /// No description provided for @asgSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get asgSaved;

  /// No description provided for @asgStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get asgStatusMissing;

  /// No description provided for @asgStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get asgStatusSubmitted;

  /// No description provided for @asgStatusLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get asgStatusLate;

  /// No description provided for @asgStatusReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get asgStatusReturned;

  /// No description provided for @asgGraded.
  ///
  /// In en, this message translates to:
  /// **'Graded'**
  String get asgGraded;

  /// No description provided for @asgScanPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the file scan'**
  String get asgScanPending;

  /// No description provided for @asgErrClosed.
  ///
  /// In en, this message translates to:
  /// **'This assignment is closed.'**
  String get asgErrClosed;

  /// No description provided for @asgErrLate.
  ///
  /// In en, this message translates to:
  /// **'The deadline passed and late work is not allowed.'**
  String get asgErrLate;

  /// No description provided for @asgErrFile.
  ///
  /// In en, this message translates to:
  /// **'A file was rejected. Use PDF, DOCX, image or zip, up to 20 MB.'**
  String get asgErrFile;

  /// No description provided for @asgErrAlready.
  ///
  /// In en, this message translates to:
  /// **'You already submitted this.'**
  String get asgErrAlready;

  /// No description provided for @asgErrSubmission.
  ///
  /// In en, this message translates to:
  /// **'Add your answer or file as the assignment asks.'**
  String get asgErrSubmission;

  /// No description provided for @asgErrPoints.
  ///
  /// In en, this message translates to:
  /// **'Points must be a number from 0 to the maximum.'**
  String get asgErrPoints;

  /// No description provided for @asgErrRubric.
  ///
  /// In en, this message translates to:
  /// **'The rubric lines must add up to the maximum points.'**
  String get asgErrRubric;

  /// No description provided for @asgErrDue.
  ///
  /// In en, this message translates to:
  /// **'Choose a due date in the future.'**
  String get asgErrDue;

  /// No description provided for @asgErrTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a title.'**
  String get asgErrTitle;

  /// No description provided for @asgErrMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum points must be above 0.'**
  String get asgErrMax;

  /// No description provided for @asgErrDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date in the future.'**
  String get asgErrDate;

  /// No description provided for @asgErrDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration must be 5 to 600 minutes.'**
  String get asgErrDuration;

  /// No description provided for @asgErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Please check what you entered.'**
  String get asgErrGeneric;

  /// No description provided for @examNew.
  ///
  /// In en, this message translates to:
  /// **'New exam'**
  String get examNew;

  /// No description provided for @examEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit exam'**
  String get examEdit;

  /// No description provided for @examEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exams yet.'**
  String get examEmpty;

  /// No description provided for @examKindMidterm.
  ///
  /// In en, this message translates to:
  /// **'Midterm'**
  String get examKindMidterm;

  /// No description provided for @examKindFinal.
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get examKindFinal;

  /// No description provided for @examKindQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get examKindQuiz;

  /// No description provided for @examKindViva.
  ///
  /// In en, this message translates to:
  /// **'Viva'**
  String get examKindViva;

  /// No description provided for @examRoom.
  ///
  /// In en, this message translates to:
  /// **'Room'**
  String get examRoom;

  /// No description provided for @examDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get examDuration;

  /// No description provided for @examWhen.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get examWhen;

  /// No description provided for @examScores.
  ///
  /// In en, this message translates to:
  /// **'Enter scores'**
  String get examScores;

  /// No description provided for @examPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish scores'**
  String get examPublish;

  /// No description provided for @examScoresPublished.
  ///
  /// In en, this message translates to:
  /// **'Scores published'**
  String get examScoresPublished;

  /// No description provided for @examScoreOf.
  ///
  /// In en, this message translates to:
  /// **'Score (max {max})'**
  String examScoreOf(String max);

  /// No description provided for @gbTitle.
  ///
  /// In en, this message translates to:
  /// **'Gradebook'**
  String get gbTitle;

  /// No description provided for @gbExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get gbExport;

  /// No description provided for @gbClassAverage.
  ///
  /// In en, this message translates to:
  /// **'Class average {avg}'**
  String gbClassAverage(String avg);

  /// No description provided for @gbNoGrade.
  ///
  /// In en, this message translates to:
  /// **'Not published yet'**
  String get gbNoGrade;

  /// No description provided for @gbStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get gbStudent;

  /// No description provided for @upTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upTitle;

  /// No description provided for @upEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing due in the next 30 days.'**
  String get upEmpty;

  /// No description provided for @upDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get upDone;

  /// No description provided for @upExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get upExam;

  /// No description provided for @upAssignment.
  ///
  /// In en, this message translates to:
  /// **'Assignment'**
  String get upAssignment;

  /// No description provided for @hubUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get hubUpcoming;

  /// No description provided for @hubUpcomingSub.
  ///
  /// In en, this message translates to:
  /// **'Due dates and exams'**
  String get hubUpcomingSub;

  /// No description provided for @clsLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get clsLessons;

  /// No description provided for @clsQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get clsQuizzes;

  /// No description provided for @clsQuestionBank.
  ///
  /// In en, this message translates to:
  /// **'Question bank'**
  String get clsQuestionBank;

  /// No description provided for @lzTitle.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lzTitle;

  /// No description provided for @lzEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lessons yet.'**
  String get lzEmpty;

  /// No description provided for @lzAddModule.
  ///
  /// In en, this message translates to:
  /// **'Add module'**
  String get lzAddModule;

  /// No description provided for @lzModuleName.
  ///
  /// In en, this message translates to:
  /// **'Module name'**
  String get lzModuleName;

  /// No description provided for @lzAddLesson.
  ///
  /// In en, this message translates to:
  /// **'Add lesson'**
  String get lzAddLesson;

  /// No description provided for @lzLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Lesson title'**
  String get lzLessonTitle;

  /// No description provided for @lzKindText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get lzKindText;

  /// No description provided for @lzKindLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get lzKindLink;

  /// No description provided for @lzBody.
  ///
  /// In en, this message translates to:
  /// **'Lesson text'**
  String get lzBody;

  /// No description provided for @lzUrl.
  ///
  /// In en, this message translates to:
  /// **'Link (https://...)'**
  String get lzUrl;

  /// No description provided for @lzPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get lzPublish;

  /// No description provided for @lzUnpublish.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get lzUnpublish;

  /// No description provided for @lzDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get lzDraft;

  /// No description provided for @lzMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get lzMarkDone;

  /// No description provided for @lzOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get lzOpenLink;

  /// No description provided for @lzDeleteModule.
  ///
  /// In en, this message translates to:
  /// **'Delete module'**
  String get lzDeleteModule;

  /// No description provided for @lzProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lessons done'**
  String lzProgress(String done, String total);

  /// No description provided for @qzProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} quizzes done'**
  String qzProgress(String done, String total);

  /// No description provided for @qzTitle.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get qzTitle;

  /// No description provided for @qzEmpty.
  ///
  /// In en, this message translates to:
  /// **'No quizzes yet.'**
  String get qzEmpty;

  /// No description provided for @qzNew.
  ///
  /// In en, this message translates to:
  /// **'New quiz'**
  String get qzNew;

  /// No description provided for @qzFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get qzFieldTitle;

  /// No description provided for @qzFieldInstr.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get qzFieldInstr;

  /// No description provided for @qzDuration.
  ///
  /// In en, this message translates to:
  /// **'Minutes allowed'**
  String get qzDuration;

  /// No description provided for @qzOpens.
  ///
  /// In en, this message translates to:
  /// **'Opens'**
  String get qzOpens;

  /// No description provided for @qzCloses.
  ///
  /// In en, this message translates to:
  /// **'Closes'**
  String get qzCloses;

  /// No description provided for @qzAttemptsField.
  ///
  /// In en, this message translates to:
  /// **'Attempts allowed'**
  String get qzAttemptsField;

  /// No description provided for @qzShowAnswers.
  ///
  /// In en, this message translates to:
  /// **'Show correct answers after the quiz closes'**
  String get qzShowAnswers;

  /// No description provided for @qzPick.
  ///
  /// In en, this message translates to:
  /// **'Questions in this quiz'**
  String get qzPick;

  /// No description provided for @qzPointsEach.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get qzPointsEach;

  /// No description provided for @qzSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get qzSaveDraft;

  /// No description provided for @qzSavePublish.
  ///
  /// In en, this message translates to:
  /// **'Save and publish'**
  String get qzSavePublish;

  /// No description provided for @qzPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish quiz'**
  String get qzPublish;

  /// No description provided for @qzClose.
  ///
  /// In en, this message translates to:
  /// **'Close quiz'**
  String get qzClose;

  /// No description provided for @qzDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete quiz'**
  String get qzDelete;

  /// No description provided for @qzStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get qzStatusDraft;

  /// No description provided for @qzStatusPublished.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get qzStatusPublished;

  /// No description provided for @qzStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get qzStatusClosed;

  /// No description provided for @qzStart.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get qzStart;

  /// No description provided for @qzResume.
  ///
  /// In en, this message translates to:
  /// **'Continue attempt'**
  String get qzResume;

  /// No description provided for @qzNotOpenYet.
  ///
  /// In en, this message translates to:
  /// **'Not open now'**
  String get qzNotOpenYet;

  /// No description provided for @qzOpensAt.
  ///
  /// In en, this message translates to:
  /// **'Opens {when}'**
  String qzOpensAt(String when);

  /// No description provided for @qzClosesAt.
  ///
  /// In en, this message translates to:
  /// **'Closes {when}'**
  String qzClosesAt(String when);

  /// No description provided for @qzMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} minutes'**
  String qzMinutes(String n);

  /// No description provided for @qzAttemptLine.
  ///
  /// In en, this message translates to:
  /// **'Attempt {n}'**
  String qzAttemptLine(String n);

  /// No description provided for @qzScore.
  ///
  /// In en, this message translates to:
  /// **'{a} / {b}'**
  String qzScore(String a, String b);

  /// No description provided for @qzPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your teacher'**
  String get qzPending;

  /// No description provided for @qzInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get qzInProgress;

  /// No description provided for @qzReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get qzReview;

  /// No description provided for @qzTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left: {t}'**
  String qzTimeLeft(String t);

  /// No description provided for @qzSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit quiz'**
  String get qzSubmit;

  /// No description provided for @qzSubmitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Submit now? You cannot change your answers afterwards.'**
  String get qzSubmitConfirm;

  /// No description provided for @qzSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get qzSubmitted;

  /// No description provided for @qzSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The last answer could not be saved. Check your connection.'**
  String get qzSaveFailed;

  /// No description provided for @qzTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up. Your saved answers were submitted.'**
  String get qzTimeUp;

  /// No description provided for @qzResultHidden.
  ///
  /// In en, this message translates to:
  /// **'Your result will show when your teacher publishes it.'**
  String get qzResultHidden;

  /// No description provided for @qzTrue.
  ///
  /// In en, this message translates to:
  /// **'True'**
  String get qzTrue;

  /// No description provided for @qzFalse.
  ///
  /// In en, this message translates to:
  /// **'False'**
  String get qzFalse;

  /// No description provided for @qzYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get qzYourAnswer;

  /// No description provided for @qzCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get qzCorrectAnswer;

  /// No description provided for @qzNeedsGrading.
  ///
  /// In en, this message translates to:
  /// **'Needs grading'**
  String get qzNeedsGrading;

  /// No description provided for @qzSavePoints.
  ///
  /// In en, this message translates to:
  /// **'Save points'**
  String get qzSavePoints;

  /// No description provided for @qzPoints.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get qzPoints;

  /// No description provided for @qzFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get qzFeedback;

  /// No description provided for @qzPublishResults.
  ///
  /// In en, this message translates to:
  /// **'Publish results'**
  String get qzPublishResults;

  /// No description provided for @qzPublishedN.
  ///
  /// In en, this message translates to:
  /// **'Results published to {n} students'**
  String qzPublishedN(String n);

  /// No description provided for @qzAttemptsList.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get qzAttemptsList;

  /// No description provided for @qzNoAttempts.
  ///
  /// In en, this message translates to:
  /// **'No attempts yet.'**
  String get qzNoAttempts;

  /// No description provided for @qzBankEmpty.
  ///
  /// In en, this message translates to:
  /// **'No questions yet.'**
  String get qzBankEmpty;

  /// No description provided for @qzAddQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add question'**
  String get qzAddQuestion;

  /// No description provided for @qzQKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get qzQKind;

  /// No description provided for @qzKindMcq.
  ///
  /// In en, this message translates to:
  /// **'Multiple choice'**
  String get qzKindMcq;

  /// No description provided for @qzKindTf.
  ///
  /// In en, this message translates to:
  /// **'True or false'**
  String get qzKindTf;

  /// No description provided for @qzKindShort.
  ///
  /// In en, this message translates to:
  /// **'Short answer'**
  String get qzKindShort;

  /// No description provided for @qzPrompt.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get qzPrompt;

  /// No description provided for @qzOption.
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String qzOption(String n);

  /// No description provided for @qzAddOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get qzAddOption;

  /// No description provided for @qzModelAnswer.
  ///
  /// In en, this message translates to:
  /// **'Model answer (only you see it)'**
  String get qzModelAnswer;

  /// No description provided for @qzExplanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation (shown after the quiz, if allowed)'**
  String get qzExplanation;

  /// No description provided for @qzErrNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This quiz is not open right now.'**
  String get qzErrNotOpen;

  /// No description provided for @qzErrAttempts.
  ///
  /// In en, this message translates to:
  /// **'You have used all your attempts.'**
  String get qzErrAttempts;

  /// No description provided for @qzErrInUse.
  ///
  /// In en, this message translates to:
  /// **'This cannot change because students already answered.'**
  String get qzErrInUse;

  /// No description provided for @qzErrNotPublished.
  ///
  /// In en, this message translates to:
  /// **'The result is not published yet.'**
  String get qzErrNotPublished;

  /// No description provided for @qzErrOptions.
  ///
  /// In en, this message translates to:
  /// **'Give 2 to 6 options, none empty.'**
  String get qzErrOptions;

  /// No description provided for @qzErrCorrect.
  ///
  /// In en, this message translates to:
  /// **'Choose the correct answer.'**
  String get qzErrCorrect;

  /// No description provided for @qzErrPrompt.
  ///
  /// In en, this message translates to:
  /// **'Write the question.'**
  String get qzErrPrompt;

  /// No description provided for @qzErrWindow.
  ///
  /// In en, this message translates to:
  /// **'The closing time must be after the opening time, and in the future.'**
  String get qzErrWindow;

  /// No description provided for @qzErrItems.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one question and give each some points.'**
  String get qzErrItems;

  /// No description provided for @qzErrLink.
  ///
  /// In en, this message translates to:
  /// **'The link must start with https://'**
  String get qzErrLink;

  /// No description provided for @upQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get upQuiz;

  /// No description provided for @clsAiHelp.
  ///
  /// In en, this message translates to:
  /// **'AI help'**
  String get clsAiHelp;

  /// No description provided for @clsStudy.
  ///
  /// In en, this message translates to:
  /// **'Study helper'**
  String get clsStudy;

  /// No description provided for @consentAiGradingTitle.
  ///
  /// In en, this message translates to:
  /// **'AI drafts for teachers'**
  String get consentAiGradingTitle;

  /// No description provided for @consentAiGradingDesc.
  ///
  /// In en, this message translates to:
  /// **'Lets an AI model read students\' answers (without names) to suggest grades and quiz questions. You always decide.'**
  String get consentAiGradingDesc;

  /// No description provided for @aiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI help for this class'**
  String get aiTitle;

  /// No description provided for @aiIntro.
  ///
  /// In en, this message translates to:
  /// **'All three are off until you turn them on. The AI only writes drafts. You accept or reject each one.'**
  String get aiIntro;

  /// No description provided for @aiGrading.
  ///
  /// In en, this message translates to:
  /// **'Grade drafts'**
  String get aiGrading;

  /// No description provided for @aiGradingDesc.
  ///
  /// In en, this message translates to:
  /// **'Suggests points and feedback for a text answer. Names are never sent.'**
  String get aiGradingDesc;

  /// No description provided for @aiQuizOpt.
  ///
  /// In en, this message translates to:
  /// **'Question drafts'**
  String get aiQuizOpt;

  /// No description provided for @aiQuizDesc.
  ///
  /// In en, this message translates to:
  /// **'Drafts quiz questions. Nothing is added until you approve it.'**
  String get aiQuizDesc;

  /// No description provided for @aiStudyOpt.
  ///
  /// In en, this message translates to:
  /// **'Study helper for students'**
  String get aiStudyOpt;

  /// No description provided for @aiStudyDesc.
  ///
  /// In en, this message translates to:
  /// **'Students can ask about this class\'s published notes and lessons.'**
  String get aiStudyDesc;

  /// No description provided for @aiNeedConsent.
  ///
  /// In en, this message translates to:
  /// **'You need to give the \"AI drafts for teachers\" consent first.'**
  String get aiNeedConsent;

  /// No description provided for @aiOpenPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Open privacy settings'**
  String get aiOpenPrivacy;

  /// No description provided for @aiUsageLine.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {used} of {limit} used today'**
  String aiUsageLine(String kind, String used, String limit);

  /// No description provided for @aiKindGrade.
  ///
  /// In en, this message translates to:
  /// **'Grade drafts'**
  String get aiKindGrade;

  /// No description provided for @aiKindQuiz.
  ///
  /// In en, this message translates to:
  /// **'Question drafts'**
  String get aiKindQuiz;

  /// No description provided for @aiKindStudy.
  ///
  /// In en, this message translates to:
  /// **'Study questions'**
  String get aiKindStudy;

  /// No description provided for @aiDraftBanner.
  ///
  /// In en, this message translates to:
  /// **'AI draft. It is only a suggestion. You decide.'**
  String get aiDraftBanner;

  /// No description provided for @aiRequestDraft.
  ///
  /// In en, this message translates to:
  /// **'Ask AI for a draft'**
  String get aiRequestDraft;

  /// No description provided for @aiWaiting.
  ///
  /// In en, this message translates to:
  /// **'The AI is working. This can take a minute.'**
  String get aiWaiting;

  /// No description provided for @aiRefresh.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get aiRefresh;

  /// No description provided for @aiAccept.
  ///
  /// In en, this message translates to:
  /// **'Use this grade'**
  String get aiAccept;

  /// No description provided for @aiReject.
  ///
  /// In en, this message translates to:
  /// **'Discard draft'**
  String get aiReject;

  /// No description provided for @aiFailed.
  ///
  /// In en, this message translates to:
  /// **'The AI could not make a draft. Please grade it yourself.'**
  String get aiFailed;

  /// No description provided for @aiFlagInjection.
  ///
  /// In en, this message translates to:
  /// **'This answer contains text that tries to give orders to the AI. Read it carefully.'**
  String get aiFlagInjection;

  /// No description provided for @aiFlagClamped.
  ///
  /// In en, this message translates to:
  /// **'The AI\'s points were out of range and were corrected.'**
  String get aiFlagClamped;

  /// No description provided for @aiAcceptedNote.
  ///
  /// In en, this message translates to:
  /// **'Saved as an unpublished grade. Students see it only after you publish.'**
  String get aiAcceptedNote;

  /// No description provided for @aiDraftWithAi.
  ///
  /// In en, this message translates to:
  /// **'Draft with AI'**
  String get aiDraftWithAi;

  /// No description provided for @aiTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get aiTopic;

  /// No description provided for @aiCount.
  ///
  /// In en, this message translates to:
  /// **'How many questions (1 to 10)'**
  String get aiCount;

  /// No description provided for @aiKindMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get aiKindMixed;

  /// No description provided for @aiRequest.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get aiRequest;

  /// No description provided for @aiQuizDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Question drafts'**
  String get aiQuizDraftTitle;

  /// No description provided for @aiApprove.
  ///
  /// In en, this message translates to:
  /// **'Add to question bank'**
  String get aiApprove;

  /// No description provided for @aiApproved.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get aiApproved;

  /// No description provided for @aiDiscardAll.
  ///
  /// In en, this message translates to:
  /// **'Discard all'**
  String get aiDiscardAll;

  /// No description provided for @aiDraftsNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is added until you approve a question. Check each answer yourself.'**
  String get aiDraftsNote;

  /// No description provided for @aiStudyTitle.
  ///
  /// In en, this message translates to:
  /// **'Study helper'**
  String get aiStudyTitle;

  /// No description provided for @aiStudyNote.
  ///
  /// In en, this message translates to:
  /// **'Answers come only from this class\'s notes and lessons. They can be wrong. Check with your teacher.'**
  String get aiStudyNote;

  /// No description provided for @aiStudyOff.
  ///
  /// In en, this message translates to:
  /// **'Your teacher has not turned this on for the class.'**
  String get aiStudyOff;

  /// No description provided for @aiYourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get aiYourQuestion;

  /// No description provided for @aiAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get aiAsk;

  /// No description provided for @aiSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get aiSources;

  /// No description provided for @aiNoAsks.
  ///
  /// In en, this message translates to:
  /// **'No questions yet.'**
  String get aiNoAsks;

  /// No description provided for @aiErrDisabled.
  ///
  /// In en, this message translates to:
  /// **'AI help is turned off for this class.'**
  String get aiErrDisabled;

  /// No description provided for @aiErrConsent.
  ///
  /// In en, this message translates to:
  /// **'This needs your consent in Privacy settings first.'**
  String get aiErrConsent;

  /// No description provided for @aiErrLimit.
  ///
  /// In en, this message translates to:
  /// **'You have used today\'s limit. Try again tomorrow.'**
  String get aiErrLimit;

  /// No description provided for @aiErrAlready.
  ///
  /// In en, this message translates to:
  /// **'There is already a draft waiting for this.'**
  String get aiErrAlready;

  /// No description provided for @aiErrTopic.
  ///
  /// In en, this message translates to:
  /// **'Write a topic of 3 to 300 characters.'**
  String get aiErrTopic;

  /// No description provided for @aiErrCount.
  ///
  /// In en, this message translates to:
  /// **'Choose 1 to 10 questions.'**
  String get aiErrCount;

  /// No description provided for @aiErrQuestion.
  ///
  /// In en, this message translates to:
  /// **'Write a question of 3 to 500 characters.'**
  String get aiErrQuestion;

  /// No description provided for @attTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attTitle;

  /// No description provided for @attSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Session title (for example \"Week 3\")'**
  String get attSessionTitle;

  /// No description provided for @attMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes open (1 to 120)'**
  String get attMinutes;

  /// No description provided for @attOpen.
  ///
  /// In en, this message translates to:
  /// **'Open attendance'**
  String get attOpen;

  /// No description provided for @attClose.
  ///
  /// In en, this message translates to:
  /// **'Close now'**
  String get attClose;

  /// No description provided for @attCodeIs.
  ///
  /// In en, this message translates to:
  /// **'Tell the class this code:'**
  String get attCodeIs;

  /// No description provided for @attCounts.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} marked'**
  String attCounts(String n, String total);

  /// No description provided for @attSummaryLine.
  ///
  /// In en, this message translates to:
  /// **'Present {p}, late {l}, excused {e}, absent {a}'**
  String attSummaryLine(String p, String l, String e, String a);

  /// No description provided for @attPresent.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get attPresent;

  /// No description provided for @attLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get attLate;

  /// No description provided for @attExcused.
  ///
  /// In en, this message translates to:
  /// **'Excused'**
  String get attExcused;

  /// No description provided for @attAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attAbsent;

  /// No description provided for @attPending.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get attPending;

  /// No description provided for @attEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Code from your teacher'**
  String get attEnterCode;

  /// No description provided for @attMarkMe.
  ///
  /// In en, this message translates to:
  /// **'Mark me present'**
  String get attMarkMe;

  /// No description provided for @attMarkedDone.
  ///
  /// In en, this message translates to:
  /// **'You are marked present.'**
  String get attMarkedDone;

  /// No description provided for @attNone.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get attNone;

  /// No description provided for @attErrCode.
  ///
  /// In en, this message translates to:
  /// **'That code is not right.'**
  String get attErrCode;

  /// No description provided for @attErrOpen.
  ///
  /// In en, this message translates to:
  /// **'A session is already open.'**
  String get attErrOpen;

  /// No description provided for @attErrMinutes.
  ///
  /// In en, this message translates to:
  /// **'Choose 1 to 120 minutes.'**
  String get attErrMinutes;

  /// No description provided for @progTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progTitle;

  /// No description provided for @progNote.
  ///
  /// In en, this message translates to:
  /// **'Only published grades are counted. Attendance counts closed sessions.'**
  String get progNote;

  /// No description provided for @progAssignments.
  ///
  /// In en, this message translates to:
  /// **'Assignments handed in: {n} of {total}'**
  String progAssignments(String n, String total);

  /// No description provided for @progNoGrades.
  ///
  /// In en, this message translates to:
  /// **'No published grades yet.'**
  String get progNoGrades;

  /// No description provided for @progAverage.
  ///
  /// In en, this message translates to:
  /// **'Average of published grades: {pct}%'**
  String progAverage(String pct);

  /// No description provided for @progNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No attendance sessions yet.'**
  String get progNoSessions;

  /// No description provided for @progAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance: {n} of {total} ({pct}%)'**
  String progAttendance(String n, String total, String pct);

  /// No description provided for @progLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons done: {n} of {total}'**
  String progLessons(String n, String total);

  /// No description provided for @eotTitle.
  ///
  /// In en, this message translates to:
  /// **'End of term'**
  String get eotTitle;

  /// No description provided for @eotBody.
  ///
  /// In en, this message translates to:
  /// **'This archives the class and stops its reminders. Nothing is deleted.'**
  String get eotBody;

  /// No description provided for @hubClassroomCounts.
  ///
  /// In en, this message translates to:
  /// **'Classroom numbers'**
  String get hubClassroomCounts;

  /// No description provided for @scTitle.
  ///
  /// In en, this message translates to:
  /// **'Classroom numbers'**
  String get scTitle;

  /// No description provided for @scNote.
  ///
  /// In en, this message translates to:
  /// **'Counts only. No names and no grades. A number under 5 is hidden.'**
  String get scNote;

  /// No description provided for @scFewer.
  ///
  /// In en, this message translates to:
  /// **'fewer than 5'**
  String get scFewer;

  /// No description provided for @scClassesActive.
  ///
  /// In en, this message translates to:
  /// **'Active classes'**
  String get scClassesActive;

  /// No description provided for @scClassesArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived classes'**
  String get scClassesArchived;

  /// No description provided for @scStudents.
  ///
  /// In en, this message translates to:
  /// **'Students in classes'**
  String get scStudents;

  /// No description provided for @scTeachers.
  ///
  /// In en, this message translates to:
  /// **'Teachers'**
  String get scTeachers;

  /// No description provided for @scAssignments.
  ///
  /// In en, this message translates to:
  /// **'Published assignments'**
  String get scAssignments;

  /// No description provided for @scQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Published quizzes'**
  String get scQuizzes;

  /// No description provided for @scSessions.
  ///
  /// In en, this message translates to:
  /// **'Attendance sessions'**
  String get scSessions;

  /// No description provided for @homeBrand.
  ///
  /// In en, this message translates to:
  /// **'OCSAR · BRAC University'**
  String get homeBrand;

  /// No description provided for @homeNavAbout.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get homeNavAbout;

  /// No description provided for @homeNavFaq.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get homeNavFaq;

  /// No description provided for @homeNotices.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get homeNotices;

  /// No description provided for @homeNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get homeNews;

  /// No description provided for @homeKicker.
  ///
  /// In en, this message translates to:
  /// **'OCSAR · BRAC UNIVERSITY'**
  String get homeKicker;

  /// No description provided for @homeTitleStart.
  ///
  /// In en, this message translates to:
  /// **'Keep your '**
  String get homeTitleStart;

  /// No description provided for @homeTitleStrong.
  ///
  /// In en, this message translates to:
  /// **'BRACU connection'**
  String get homeTitleStrong;

  /// No description provided for @homeTitleEnd.
  ///
  /// In en, this message translates to:
  /// **' alive.'**
  String get homeTitleEnd;

  /// No description provided for @homeIAmAlumni.
  ///
  /// In en, this message translates to:
  /// **'I am an alumnus'**
  String get homeIAmAlumni;

  /// No description provided for @homeIAmStudent.
  ///
  /// In en, this message translates to:
  /// **'I am a student'**
  String get homeIAmStudent;

  /// No description provided for @homeIntroAlumni.
  ///
  /// In en, this message translates to:
  /// **'We welcome all BRAC University alumni to reconnect with the university. Log in and complete your alumni profile to keep your information updated and stay connected with the BRACU alumni community.'**
  String get homeIntroAlumni;

  /// No description provided for @homeIntroStudent.
  ///
  /// In en, this message translates to:
  /// **'Get ready for the world of work you are about to enter. Create your account and stay connected with the BRACU community from your student days onward.'**
  String get homeIntroStudent;

  /// No description provided for @homeCtaAlumni.
  ///
  /// In en, this message translates to:
  /// **'Complete your alumni profile'**
  String get homeCtaAlumni;

  /// No description provided for @homeCtaStudent.
  ///
  /// In en, this message translates to:
  /// **'Create your student account'**
  String get homeCtaStudent;

  /// No description provided for @homePosterTitle.
  ///
  /// In en, this message translates to:
  /// **'ACTIVATE YOUR BRACU PROFILE TODAY!'**
  String get homePosterTitle;

  /// No description provided for @homePosterSub.
  ///
  /// In en, this message translates to:
  /// **'Stay connected with your university.'**
  String get homePosterSub;

  /// No description provided for @homeEventKicker.
  ///
  /// In en, this message translates to:
  /// **'READY FOR SILVER JUBILEE'**
  String get homeEventKicker;

  /// No description provided for @homeEventTitle.
  ///
  /// In en, this message translates to:
  /// **'RS Alumni Picnic 2027'**
  String get homeEventTitle;

  /// No description provided for @homeEventSub.
  ///
  /// In en, this message translates to:
  /// **'Let\'s relive the memories once again'**
  String get homeEventSub;

  /// No description provided for @homeEventToday.
  ///
  /// In en, this message translates to:
  /// **'It is today!'**
  String get homeEventToday;

  /// No description provided for @homeEventDays.
  ///
  /// In en, this message translates to:
  /// **'Days to go: {days}'**
  String homeEventDays(String days);

  /// No description provided for @homeEventDetails.
  ///
  /// In en, this message translates to:
  /// **'Event details'**
  String get homeEventDetails;

  /// No description provided for @homeEventBody.
  ///
  /// In en, this message translates to:
  /// **'Friday, 8 January 2027, 8:30 AM to 5:30 PM\nResidential Campus, Savar\nOpen to all departments, 1st to 18th Convocation attendees'**
  String get homeEventBody;

  /// No description provided for @homeAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'OCSAR helps students move into their professional life'**
  String get homeAboutTitle;

  /// No description provided for @homeAboutBody.
  ///
  /// In en, this message translates to:
  /// **'Our objective is to prepare graduates well for the world of work they are about to enter. We are there to help whether you need to write a CV, structure a cover letter, win an internship, improve your interview technique, or gain the confidence to show your strengths to recruiters.'**
  String get homeAboutBody;

  /// No description provided for @homeJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey with us'**
  String get homeJourneyTitle;

  /// No description provided for @homeStep1.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get homeStep1;

  /// No description provided for @homeStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Create an account with your BRAC University email.'**
  String get homeStep1Body;

  /// No description provided for @homeStep2.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get homeStep2;

  /// No description provided for @homeStep2Body.
  ///
  /// In en, this message translates to:
  /// **'We check that you belong to the BRACU family, so everyone knows the community is real.'**
  String get homeStep2Body;

  /// No description provided for @homeStep3.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get homeStep3;

  /// No description provided for @homeStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Get back in touch with your university and the people who studied here.'**
  String get homeStep3Body;

  /// No description provided for @homeStep4.
  ///
  /// In en, this message translates to:
  /// **'Give back'**
  String get homeStep4;

  /// No description provided for @homeStep4Body.
  ///
  /// In en, this message translates to:
  /// **'Share your time and experience with the students coming after you.'**
  String get homeStep4Body;

  /// No description provided for @homeFaqTitle.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get homeFaqTitle;

  /// No description provided for @homeFaq1Q.
  ///
  /// In en, this message translates to:
  /// **'Who can join?'**
  String get homeFaq1Q;

  /// No description provided for @homeFaq1A.
  ///
  /// In en, this message translates to:
  /// **'BRAC University students, alumni and OCSAR staff.'**
  String get homeFaq1A;

  /// No description provided for @homeFaq2Q.
  ///
  /// In en, this message translates to:
  /// **'Does it cost anything?'**
  String get homeFaq2Q;

  /// No description provided for @homeFaq2A.
  ///
  /// In en, this message translates to:
  /// **'No. There are no payments in this app.'**
  String get homeFaq2A;

  /// No description provided for @homeFaq3Q.
  ///
  /// In en, this message translates to:
  /// **'Who can see my information?'**
  String get homeFaq3Q;

  /// No description provided for @homeFaq3A.
  ///
  /// In en, this message translates to:
  /// **'You choose what other members can see, and you can change it at any time in your privacy settings.'**
  String get homeFaq3A;

  /// No description provided for @homeFooter.
  ///
  /// In en, this message translates to:
  /// **'Office of Career Services & Alumni Relations, BRAC University. Pilot version.'**
  String get homeFooter;

  /// No description provided for @routerTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask alumni directly'**
  String get routerTitle;

  /// No description provided for @routerIntro.
  ///
  /// In en, this message translates to:
  /// **'The app picks up to 3 alumni whose skills fit your question and asks them to answer. Your name is not shown if you posted anonymously.'**
  String get routerIntro;

  /// No description provided for @routerSend.
  ///
  /// In en, this message translates to:
  /// **'Send to alumni'**
  String get routerSend;

  /// No description provided for @routerLeft.
  ///
  /// In en, this message translates to:
  /// **'Questions you can still send this week: {n}'**
  String routerLeft(String n);

  /// No description provided for @routerQueued.
  ///
  /// In en, this message translates to:
  /// **'Looking for the right people. This can take a minute.'**
  String get routerQueued;

  /// No description provided for @routerWaiting.
  ///
  /// In en, this message translates to:
  /// **'Sent. Alumni still to reply: {n}'**
  String routerWaiting(String n);

  /// No description provided for @routerAccepted.
  ///
  /// In en, this message translates to:
  /// **'Alumni who agreed to answer: {n}'**
  String routerAccepted(String n);

  /// No description provided for @routerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No one is free right now. Your question stays in the forum.'**
  String get routerNoMatch;

  /// No description provided for @routerFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while looking. Your question stays in the forum.'**
  String get routerFailed;

  /// No description provided for @routerRefresh.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get routerRefresh;

  /// No description provided for @routerOpenPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Open privacy settings'**
  String get routerOpenPrivacy;

  /// No description provided for @routerInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions for you'**
  String get routerInboxTitle;

  /// No description provided for @routerInboxSub.
  ///
  /// In en, this message translates to:
  /// **'Students who need your advice'**
  String get routerInboxSub;

  /// No description provided for @routerMentoring.
  ///
  /// In en, this message translates to:
  /// **'Send me student questions'**
  String get routerMentoring;

  /// No description provided for @routerMentoringSub.
  ///
  /// In en, this message translates to:
  /// **'Matched to your skills and work. AI is used to match.'**
  String get routerMentoringSub;

  /// No description provided for @routerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause for now'**
  String get routerPause;

  /// No description provided for @routerWeekly.
  ///
  /// In en, this message translates to:
  /// **'At most {n} questions a week'**
  String routerWeekly(String n);

  /// No description provided for @routerNeedConsent.
  ///
  /// In en, this message translates to:
  /// **'Give the AI processing consent to receive questions.'**
  String get routerNeedConsent;

  /// No description provided for @routerEmpty.
  ///
  /// In en, this message translates to:
  /// **'No questions yet.'**
  String get routerEmpty;

  /// No description provided for @routerHoursLeft.
  ///
  /// In en, this message translates to:
  /// **'Hours left to reply: {n}'**
  String routerHoursLeft(String n);

  /// No description provided for @routerYouAccepted.
  ///
  /// In en, this message translates to:
  /// **'You agreed to answer.'**
  String get routerYouAccepted;

  /// No description provided for @routerYouDeclined.
  ///
  /// In en, this message translates to:
  /// **'You said no.'**
  String get routerYouDeclined;

  /// No description provided for @routerExpired.
  ///
  /// In en, this message translates to:
  /// **'This offer has expired.'**
  String get routerExpired;

  /// No description provided for @routerAccept.
  ///
  /// In en, this message translates to:
  /// **'I will answer'**
  String get routerAccept;

  /// No description provided for @routerDecline.
  ///
  /// In en, this message translates to:
  /// **'Not me'**
  String get routerDecline;

  /// No description provided for @routerRead.
  ///
  /// In en, this message translates to:
  /// **'Open question'**
  String get routerRead;

  /// No description provided for @routerErrNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do that.'**
  String get routerErrNotAllowed;

  /// No description provided for @routerErrConsent.
  ///
  /// In en, this message translates to:
  /// **'This needs your AI processing consent in Privacy settings.'**
  String get routerErrConsent;

  /// No description provided for @routerErrLimit.
  ///
  /// In en, this message translates to:
  /// **'You have used this week\'s limit. Try again later.'**
  String get routerErrLimit;

  /// No description provided for @routerErrAlready.
  ///
  /// In en, this message translates to:
  /// **'This question was already sent.'**
  String get routerErrAlready;

  /// No description provided for @routerErrNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This offer is no longer open.'**
  String get routerErrNotOpen;

  /// No description provided for @routerErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet.'**
  String get routerErrNetwork;

  /// No description provided for @routerErrUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get routerErrUnknown;

  /// No description provided for @hubxMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String hubxMorning(String name);

  /// No description provided for @hubxAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String hubxAfternoon(String name);

  /// No description provided for @hubxEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String hubxEvening(String name);

  /// No description provided for @hubxAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get hubxAll;

  /// No description provided for @hubxCareer.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get hubxCareer;

  /// No description provided for @hubxLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get hubxLearning;

  /// No description provided for @hubxCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get hubxCommunity;

  /// No description provided for @hubxAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get hubxAccount;

  /// No description provided for @hubxStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get hubxStaff;

  /// No description provided for @hubxSearch.
  ///
  /// In en, this message translates to:
  /// **'Search, for example \"class\" or \"job\"'**
  String get hubxSearch;

  /// No description provided for @hubxNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches. Try another word.'**
  String get hubxNothing;

  /// No description provided for @hubxPin.
  ///
  /// In en, this message translates to:
  /// **'Pin to the top'**
  String get hubxPin;

  /// No description provided for @hubxUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get hubxUnpin;

  /// No description provided for @hubxSteps.
  ///
  /// In en, this message translates to:
  /// **'Next steps: {done} of 2 done'**
  String hubxSteps(String done);

  /// No description provided for @hubxStepProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get hubxStepProfile;

  /// No description provided for @hubxStepVerify.
  ///
  /// In en, this message translates to:
  /// **'Get verified'**
  String get hubxStepVerify;

  /// No description provided for @hubxStepAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask the community a question'**
  String get hubxStepAsk;

  /// No description provided for @hubMentors.
  ///
  /// In en, this message translates to:
  /// **'Find a mentor'**
  String get hubMentors;

  /// No description provided for @hubMentorsSub.
  ///
  /// In en, this message translates to:
  /// **'Tell us your goal; we suggest alumni who can help'**
  String get hubMentorsSub;

  /// No description provided for @mnTitle.
  ///
  /// In en, this message translates to:
  /// **'Mentors'**
  String get mnTitle;

  /// No description provided for @mnGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your goals'**
  String get mnGoalsTitle;

  /// No description provided for @mnAddGoal.
  ///
  /// In en, this message translates to:
  /// **'Add a goal'**
  String get mnAddGoal;

  /// No description provided for @mnGoalHint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to achieve?'**
  String get mnGoalHint;

  /// No description provided for @mnGoalType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get mnGoalType;

  /// No description provided for @mnTypeMsAbroad.
  ///
  /// In en, this message translates to:
  /// **'Master\'s abroad'**
  String get mnTypeMsAbroad;

  /// No description provided for @mnTypeSoftwareJob.
  ///
  /// In en, this message translates to:
  /// **'Software job'**
  String get mnTypeSoftwareJob;

  /// No description provided for @mnTypeResearch.
  ///
  /// In en, this message translates to:
  /// **'Research'**
  String get mnTypeResearch;

  /// No description provided for @mnTypeFintech.
  ///
  /// In en, this message translates to:
  /// **'Fintech'**
  String get mnTypeFintech;

  /// No description provided for @mnTypeStartup.
  ///
  /// In en, this message translates to:
  /// **'Startup'**
  String get mnTypeStartup;

  /// No description provided for @mnTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get mnTypeOther;

  /// No description provided for @mnGoalDate.
  ///
  /// In en, this message translates to:
  /// **'Target date (optional)'**
  String get mnGoalDate;

  /// No description provided for @mnSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get mnSave;

  /// No description provided for @mnCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get mnCancel;

  /// No description provided for @mnRemoveGoal.
  ///
  /// In en, this message translates to:
  /// **'Remove this goal'**
  String get mnRemoveGoal;

  /// No description provided for @mnNoGoals.
  ///
  /// In en, this message translates to:
  /// **'Add a goal to see alumni who can help.'**
  String get mnNoGoals;

  /// No description provided for @mnSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested mentors'**
  String get mnSuggested;

  /// No description provided for @mnNoSuggestions.
  ///
  /// In en, this message translates to:
  /// **'No mentor fits this goal yet. Try other words, or check back as more alumni join.'**
  String get mnNoSuggestions;

  /// No description provided for @mnMatch.
  ///
  /// In en, this message translates to:
  /// **'{n}% match'**
  String mnMatch(int n);

  /// No description provided for @mnBatch.
  ///
  /// In en, this message translates to:
  /// **'Batch {year}'**
  String mnBatch(int year);

  /// No description provided for @mnAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask to mentor me'**
  String get mnAsk;

  /// No description provided for @mnAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask {name}'**
  String mnAskTitle(String name);

  /// No description provided for @mnMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Say hello and what you hope to learn (optional)'**
  String get mnMessageHint;

  /// No description provided for @mnSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get mnSend;

  /// No description provided for @mnRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get mnRequested;

  /// No description provided for @mnYourMentor.
  ///
  /// In en, this message translates to:
  /// **'Your mentor'**
  String get mnYourMentor;

  /// No description provided for @mnMyRequests.
  ///
  /// In en, this message translates to:
  /// **'My mentoring requests'**
  String get mnMyRequests;

  /// No description provided for @mnNoRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests yet.'**
  String get mnNoRequests;

  /// No description provided for @mnStatusRequested.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get mnStatusRequested;

  /// No description provided for @mnStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get mnStatusAccepted;

  /// No description provided for @mnStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get mnStatusDeclined;

  /// No description provided for @mnStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get mnStatusCancelled;

  /// No description provided for @mnStatusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get mnStatusEnded;

  /// No description provided for @mnWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get mnWithdraw;

  /// No description provided for @mnEnd.
  ///
  /// In en, this message translates to:
  /// **'End mentoring'**
  String get mnEnd;

  /// No description provided for @mnMentorTitle.
  ///
  /// In en, this message translates to:
  /// **'Your mentees'**
  String get mnMentorTitle;

  /// No description provided for @mnSpots.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {max} mentee spots used'**
  String mnSpots(int taken, int max);

  /// No description provided for @mnMentoringOff.
  ///
  /// In en, this message translates to:
  /// **'Mentoring is off. Turn it on so students can find you.'**
  String get mnMentoringOff;

  /// No description provided for @mnOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get mnOpenSettings;

  /// No description provided for @mnIncoming.
  ///
  /// In en, this message translates to:
  /// **'Requests for you'**
  String get mnIncoming;

  /// No description provided for @mnNoIncoming.
  ///
  /// In en, this message translates to:
  /// **'No requests for you yet.'**
  String get mnNoIncoming;

  /// No description provided for @mnAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get mnAccept;

  /// No description provided for @mnDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get mnDecline;

  /// No description provided for @mnGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal: {goal}'**
  String mnGoalLabel(String goal);

  /// No description provided for @mnNotForYou.
  ///
  /// In en, this message translates to:
  /// **'Mentor matching is for students and alumni.'**
  String get mnNotForYou;

  /// No description provided for @mnErrFull.
  ///
  /// In en, this message translates to:
  /// **'You have reached your mentee limit.'**
  String get mnErrFull;

  /// No description provided for @mnErrGoalText.
  ///
  /// In en, this message translates to:
  /// **'Describe your goal in 3 to 255 characters.'**
  String get mnErrGoalText;

  /// No description provided for @mnErrGoalDate.
  ///
  /// In en, this message translates to:
  /// **'Pick today or a later date.'**
  String get mnErrGoalDate;

  /// No description provided for @mnErrLimit.
  ///
  /// In en, this message translates to:
  /// **'You can have 3 active goals and 3 open mentors at a time.'**
  String get mnErrLimit;

  /// No description provided for @mnErrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already have an open request with this mentor.'**
  String get mnErrDuplicate;

  /// No description provided for @mnErrCandidate.
  ///
  /// In en, this message translates to:
  /// **'This mentor cannot take requests right now.'**
  String get mnErrCandidate;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
