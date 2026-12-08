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

  @override
  String get hubProfile => 'আমার প্রোফাইল';

  @override
  String get hubProfileSub => 'পরিচিতি, পড়াশোনা, কাজ ও দক্ষতা';

  @override
  String get hubPrivacy => 'গোপনীয়তা ও সম্মতি';

  @override
  String get hubPrivacySub => 'আপনার তথ্য নিয়ে আমরা কী করতে পারি তা ঠিক করুন';

  @override
  String get hubVerify => 'যাচাই';

  @override
  String get hubVerifySub => 'আপনার অবস্থা ও অ্যালামনাই রেকর্ড দাবি';

  @override
  String get hubStaffQueue => 'যাচাইয়ের তালিকা';

  @override
  String get hubStaffQueueSub => 'শুধু কর্মীদের জন্য: অনুমোদন বা প্রত্যাখ্যান';

  @override
  String get profileTitle => 'আমার প্রোফাইল';

  @override
  String get headlineLabel => 'সংক্ষিপ্ত পরিচিতি';

  @override
  String get bioLabel => 'আমার সম্পর্কে';

  @override
  String get batchYearLabel => 'ব্যাচ / পাসের বছর';

  @override
  String get cityLabel => 'শহর';

  @override
  String get countryLabel => 'দেশ';

  @override
  String get linkedinLabel => 'লিংকডইন লিংক (https://...)';

  @override
  String get githubLabel => 'গিটহাব লিংক (https://...)';

  @override
  String get visibilityLabel => 'কারা আমার প্রোফাইল দেখতে পারবে';

  @override
  String get visibilityPublic => 'সাইন-ইন করা সবাই';

  @override
  String get visibilityBracuOnly => 'যাচাই করা BRACU সদস্যরা';

  @override
  String get visibilityPrivate => 'শুধু আমি';

  @override
  String get visibilityHelp =>
      'ব্যক্তিগত প্রোফাইল খোঁজা বা মেন্টরের তালিকায় আসে না।';

  @override
  String get saveButton => 'সংরক্ষণ করুন';

  @override
  String get savedMessage => 'সংরক্ষণ হয়েছে।';

  @override
  String get alumniBadge => 'যাচাইকৃত অ্যালামনাই';

  @override
  String get educationTitle => 'পড়াশোনা';

  @override
  String get workTitle => 'কাজ';

  @override
  String get skillsTitle => 'দক্ষতা';

  @override
  String get addButton => 'যোগ করুন';

  @override
  String get deleteButton => 'মুছুন';

  @override
  String get cancelButton => 'বাতিল';

  @override
  String get noneYet => 'এখনো কিছু যোগ করা হয়নি।';

  @override
  String get institutionLabel => 'স্কুল / বিশ্ববিদ্যালয়';

  @override
  String get degreeLabel => 'ডিগ্রি';

  @override
  String get fieldLabel => 'পড়ার বিষয়';

  @override
  String get startYearLabel => 'শুরুর বছর';

  @override
  String get endYearLabel => 'শেষের বছর';

  @override
  String get jobTitleLabel => 'পদের নাম';

  @override
  String get companyLabel => 'প্রতিষ্ঠান';

  @override
  String get currentJobLabel => 'এখন এখানেই কাজ করছি';

  @override
  String get descriptionLabel => 'বিবরণ (ঐচ্ছিক)';

  @override
  String get skillLabel => 'দক্ষতা';

  @override
  String get levelLabel => 'মান (১ থেকে ৫)';

  @override
  String get errHeadlineLong => 'পরিচিতি ২০০ অক্ষরের বেশি হতে পারবে না।';

  @override
  String get errBioLong => '\"আমার সম্পর্কে\" ২০০০ অক্ষরের বেশি হতে পারবে না।';

  @override
  String get errUrlInvalid => 'লিংক অবশ্যই https:// দিয়ে শুরু হতে হবে।';

  @override
  String get errYearInvalid => 'সঠিক বছর বা সংখ্যা দিন।';

  @override
  String get errYearOrder => 'শেষের বছর শুরুর বছরের আগে হতে পারে না।';

  @override
  String get errRequired => 'প্রয়োজনীয় ঘরটি পূরণ করুন।';

  @override
  String get errPermission => 'এই কাজের অনুমতি আপনার নেই।';

  @override
  String get errNotFound => 'খুঁজে পাওয়া যায়নি।';

  @override
  String get errInvalidInput => 'এই মানগুলো গ্রহণ করা হয়নি।';

  @override
  String get loadingFailed => 'লোড করা যায়নি। ফিরে গিয়ে আবার চেষ্টা করুন।';

  @override
  String get privacyTitle => 'গোপনীয়তা ও সম্মতি';

  @override
  String get privacyIntro =>
      'প্রতিটি সিদ্ধান্ত আলাদা। আপনি যেকোনো সময় মত বদলাতে পারেন।';

  @override
  String get consentAiTitle => 'এআই-এর মাধ্যমে প্রক্রিয়াকরণ';

  @override
  String get consentAiDesc =>
      'এআই সহায়করা আপনার প্রশ্ন ও নথি পড়তে পারবে। বন্ধ থাকলে আপনার জন্য এআই সুবিধা চালু হবে না।';

  @override
  String get consentAdmissionsTitle => 'ভর্তির ফলাফল শেয়ার';

  @override
  String get consentAdmissionsDesc =>
      'আপনার ভর্তির ফলাফল অন্য যাচাইকৃত ব্যবহারকারীদের দেখানো হবে। বন্ধ থাকলে ফলাফল শুধু আপনার কাছে থাকবে।';

  @override
  String get consentProfileTitle => 'প্রোফাইল দৃশ্যমানতা';

  @override
  String get consentProfileDesc =>
      'অন্য ব্যবহারকারীরা আপনাকে খুঁজে পাবে ও প্রোফাইল দেখবে। বন্ধ থাকলে মেন্টর খোঁজা ও বুকিং সীমিত হবে।';

  @override
  String get consentAnalyticsTitle => 'পরিসংখ্যান';

  @override
  String get consentAnalyticsDesc =>
      'OCSAR-এর ড্যাশবোর্ডের হিসাবে আপনার কার্যকলাপ গোনা হবে। বন্ধ থাকলে ব্যক্তিভিত্তিক হিসাবের বাইরে থাকবেন।';

  @override
  String get requestsTitle => 'আপনার তথ্যের অধিকার';

  @override
  String get requestAccess => 'আমার তথ্যের একটি কপি চাই';

  @override
  String get requestCorrect => 'আমার তথ্য সংশোধন করতে চাই';

  @override
  String get requestErase => 'আমার তথ্য মুছে ফেলতে চাই';

  @override
  String get requestWithdraw => 'সম্মতি তুলে নিতে চাই';

  @override
  String get requestDetailLabel => 'বিস্তারিত (ঐচ্ছিক)';

  @override
  String get requestSend => 'অনুরোধ পাঠান';

  @override
  String get requestSent => 'অনুরোধ পাঠানো হয়েছে। OCSAR উত্তর দেবে।';

  @override
  String get requestHistory => 'আপনার অনুরোধগুলো';

  @override
  String get requestStatusOpen => 'খোলা';

  @override
  String get requestStatusInProgress => 'চলছে';

  @override
  String get requestStatusDone => 'সম্পন্ন';

  @override
  String get requestStatusRejected => 'নাকচ';

  @override
  String get eraseWarning =>
      'মুছে ফেললে আপনার প্রোফাইল, দক্ষতা, ফাইল ও লগইন চলে যাবে। এটি আর ফেরানো যাবে না।';

  @override
  String get verifyTitle => 'যাচাই';

  @override
  String get verifyStatusTitle => 'আপনার যাচাই';

  @override
  String get verifyNone => 'এখনো কোনো যাচাই হয়নি।';

  @override
  String get verifyApproved => 'অনুমোদিত';

  @override
  String get verifyPending => 'অপেক্ষমাণ';

  @override
  String get verifyRejected => 'অনুমোদিত হয়নি';

  @override
  String get methodBracuEmail => 'BRACU ইমেইল';

  @override
  String get methodAlumniRecord => 'অ্যালামনাই রেকর্ড';

  @override
  String get methodManualReview => 'হাতে-কলমে পর্যালোচনা';

  @override
  String get claimTitle => 'আপনার অ্যালামনাই রেকর্ড দাবি করুন';

  @override
  String get claimHelp =>
      'OCSAR আপনাকে একটি দাবির কোড দিয়েছে। রেকর্ডটি যুক্ত করতে কোডটি এখানে বসান। প্রতিটি কোড একবারই কাজ করে।';

  @override
  String get claimTokenLabel => 'দাবির কোড';

  @override
  String get claimButton => 'রেকর্ড দাবি করুন';

  @override
  String get claimDone => 'হয়ে গেছে। আপনি এখন যাচাইকৃত অ্যালামনাই।';

  @override
  String get errClaimInvalid =>
      'কোডটি ভুল অথবা মেয়াদ শেষ। OCSAR-এর কাছ থেকে নতুন কোড নিন।';

  @override
  String get errClaimDifferentEmail =>
      'এই কোড অন্য একটি ইমেইল ঠিকানার জন্য দেওয়া হয়েছিল।';

  @override
  String get errClaimNotActive =>
      'আগে ইমেইল নিশ্চিত করুন, তারপর আবার চেষ্টা করুন।';

  @override
  String get errClaimEmpty => 'আপনার দাবির কোড বসান।';

  @override
  String get staffQueueTitle => 'যাচাইয়ের তালিকা';

  @override
  String get approveButton => 'অনুমোদন';

  @override
  String get rejectButton => 'প্রত্যাখ্যান';

  @override
  String get queueEmpty => 'কিছু অপেক্ষায় নেই।';

  @override
  String get reviewDone => 'সিদ্ধান্ত সংরক্ষিত হয়েছে।';

  @override
  String get staffOnly => 'এই পাতা শুধু OCSAR কর্মীদের জন্য।';

  @override
  String get forgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get resetEmailSent =>
      'এই ঠিকানায় অ্যাকাউন্ট থাকলে আমরা একটি রিসেট লিংক পাঠিয়েছি।';

  @override
  String get resetTitle => 'নতুন পাসওয়ার্ড দিন';

  @override
  String get newPasswordLabel => 'নতুন পাসওয়ার্ড';

  @override
  String get updatePasswordButton => 'পাসওয়ার্ড বদলান';

  @override
  String get passwordUpdated => 'পাসওয়ার্ড বদলানো হয়েছে।';

  @override
  String get landingHeroTitle =>
      'আপনার ব্র্যাক ইউনিভার্সিটির নেটওয়ার্ক, এক জায়গায়';

  @override
  String get landingHeroSub =>
      'শিক্ষার্থী, প্রাক্তন শিক্ষার্থী ও OCSAR কর্মীদের জন্য: যাচাইকৃত প্রোফাইল, মেন্টরিং, প্রশ্নোত্তরের ফোরাম আর সত্যিকারের সুযোগ। পাইলট সংস্করণ।';

  @override
  String get landingCtaCreate => 'অ্যাকাউন্ট খুলুন';

  @override
  String get landingCtaExplore => 'সুবিধাগুলো দেখুন';

  @override
  String get landingBrand => 'BRACU অ্যালামনাই ও স্টুডেন্ট প্ল্যাটফর্ম';

  @override
  String get audienceTitle => 'আপনার ভূমিকা বেছে নিন, দেখুন আপনার কী লাভ';

  @override
  String get audAll => 'সবাই';

  @override
  String get audStudent => 'শিক্ষার্থী';

  @override
  String get audAlumni => 'প্রাক্তন শিক্ষার্থী';

  @override
  String get audStaff => 'OCSAR কর্মী';

  @override
  String get audAllDesc =>
      'একটাই যাচাইকৃত সমাজ: শিক্ষার্থীরা পথ খুঁজে পায়, প্রাক্তনরা ফিরিয়ে দেয়, OCSAR দেখে কী কাজ করছে।';

  @override
  String get audStudentDesc =>
      'মেন্টর খুঁজুন, প্রাক্তনদের কাছে মিটিং চান, সিভি দেখিয়ে নিন এবং ভর্তির সত্যিকারের ফলাফল থেকে শিখুন।';

  @override
  String get audAlumniDesc =>
      'নিজের শর্তে অভিজ্ঞতা ভাগ করুন: শিক্ষার্থীদের সঙ্গে মিটিং করুন, প্রশ্নের উত্তর দিন, সুযোগ ও রেফারেল দিন। যখন খুশি থামিয়ে রাখতে পারবেন।';

  @override
  String get audStaffDesc =>
      'প্রাক্তনদের যাচাই করুন, সমাজ দেখভাল করুন, ইভেন্ট ও ঘোষণা দিন এবং এক ড্যাশবোর্ডে প্রভাব দেখুন।';

  @override
  String get featuresTitle => 'আপনি কী করতে পারবেন';

  @override
  String get statusLive => 'এখনই পাওয়া যাচ্ছে';

  @override
  String get statusSoon => 'শিগগিরই আসছে';

  @override
  String get featureAudiences => 'যাদের জন্য';

  @override
  String get feature1Title => 'যাচাইকৃত পরিচয় ও প্রোফাইল';

  @override
  String get feature1Desc =>
      'BRACU ইমেইল দিয়ে সাইন আপ করুন, অথবা আপনার অ্যালামনাই রেকর্ড দাবি করুন। প্রোফাইল, পড়াশোনা, কাজ ও দক্ষতা এক জায়গায় রাখুন এবং কারা দেখবে তা নিজেই ঠিক করুন।';

  @override
  String get feature2Title => 'মেন্টর মেলানো';

  @override
  String get feature2Desc =>
      'আপনার লক্ষ্য জানান, যেমন বিদেশে এমএস বা সফটওয়্যার চাকরি, আর যাঁরা এটা করে দেখিয়েছেন তাঁদের সঙ্গে পরিচিত হন। মেন্টররা সীমা ঠিক করতে ও বিরতি নিতে পারেন।';

  @override
  String get feature3Title => 'প্রশ্ন পাঠানোর পথ (Ask Router)';

  @override
  String get feature3Desc =>
      'একটি প্রশ্ন পাঠান, সেটি আপনার জন্য সবচেয়ে উপযুক্ত প্রাক্তনদের কাছে পৌঁছে যাবে। সাপ্তাহিক সীমা থাকায় প্রাক্তনরা চাপে পড়েন না।';

  @override
  String get feature4Title => 'সুযোগ ও রেফারেল';

  @override
  String get feature4Desc =>
      'যাচাইকৃত প্রাক্তনদের দেওয়া চাকরি, ইন্টার্নশিপ ও বৃত্তি, সঙ্গে রেফারেল ট্র্যাকিং। প্রতিটি পোস্ট প্রতারণার জন্য যাচাই করা হয়।';

  @override
  String get feature5Title => 'ক্যারিয়ার সহকারী';

  @override
  String get feature5Desc =>
      'একটি এআই সহায়ক, যে শুধু OCSAR-অনুমোদিত উৎস থেকে ক্যারিয়ারের প্রশ্নের উত্তর দেয় এবং প্রতিটি উত্তর কোথা থেকে এসেছে তা দেখায়।';

  @override
  String get feature6Title => 'প্রশ্নোত্তর ফোরাম';

  @override
  String get feature6Desc =>
      'প্রকাশ্যে বা ব্যক্তিগতভাবে, এমনকি নাম গোপন রেখেও প্রশ্ন করুন। মডারেটররা আলোচনা ভদ্র রাখেন।';

  @override
  String get feature7Title => 'প্রাক্তনদের সঙ্গে মিটিং';

  @override
  String get feature7Desc =>
      'একজন প্রাক্তনের কাছে মিটিং চান, দুজনে সময় ঠিক করুন, এক ঘণ্টা আগে নোটিফিকেশন পান।';

  @override
  String get feature8Title => 'রিজিউমি, এসওপি ও সিভি পর্যালোচনা';

  @override
  String get feature8Desc =>
      'নথি আপলোড করুন আর একজন প্রাক্তনের কাছ থেকে সরাসরি মতামত পান। আপনার ফাইল ব্যক্তিগত থাকে।';

  @override
  String get feature9Title => 'ভর্তির ফলাফল';

  @override
  String get feature9Desc =>
      'কারা কোথায় ভর্তি হয়েছেন এবং কী কাজে লেগেছে তা দেখুন, প্রমাণ কর্মীরা যাচাই করে দেন। শুধু সম্মতি থাকলেই শেয়ার হয়।';

  @override
  String get feature10Title => 'ইভেন্ট, ঘোষণা ও প্রভাব';

  @override
  String get feature10Desc =>
      'খবর জানুন, ইভেন্টে যোগ দিন, আর OCSAR দেখুক কীসে মানুষের উপকার হচ্ছে।';

  @override
  String get stepsTitle => 'কীভাবে কাজ করে';

  @override
  String get step1Title => '১. সাইন আপ';

  @override
  String get step1Desc =>
      'আপনার BRACU ইমেইল ব্যবহার করুন, অথবা প্রাক্তনদের জন্য OCSAR-এর পাঠানো দাবির কোড।';

  @override
  String get step2Title => '২. যাচাই';

  @override
  String get step2Desc =>
      'আপনার তথ্য দিলেই সঙ্গে সঙ্গে অ্যাকাউন্ট চালু হয়। প্রয়োজনে বাকিটা স্টাফ হাতে যাচাই করেন।';

  @override
  String get step3Title => '৩. যুক্ত হোন, এগিয়ে যান';

  @override
  String get step3Desc =>
      'প্রোফাইল পূরণ করুন এবং সুবিধাগুলো চালু হওয়ার সঙ্গে সঙ্গে ব্যবহার শুরু করুন।';

  @override
  String get trustTitle => 'আপনার তথ্য, আপনার সিদ্ধান্ত';

  @override
  String get trustBody =>
      'আমরা চারটি আলাদা অনুমতি চাই। যেকোনোটি আপনি যেকোনো সময় বদলাতে পারেন, এবং নিজের তথ্যের কপি বা তা মুছে ফেলার অনুরোধও করতে পারেন।';

  @override
  String get faqTitle => 'প্রশ্ন ও উত্তর';

  @override
  String get faq1Q => 'কারা যোগ দিতে পারবেন?';

  @override
  String get faq1A =>
      'ব্র্যাক ইউনিভার্সিটির বর্তমান শিক্ষার্থী ও প্রাক্তন শিক্ষার্থীরা। শিক্ষার্থীরা BRACU ইমেইল দিয়ে সাইন আপ করেন। প্রাক্তনরা OCSAR-এর দেওয়া দাবির কোড ব্যবহার করেন।';

  @override
  String get faq2Q => 'এটা কি বিনামূল্যে?';

  @override
  String get faq2A => 'হ্যাঁ। এই সংস্করণে কোনো টাকা লেনদেন নেই।';

  @override
  String get faq3Q => 'আমার প্রোফাইল কে দেখতে পাবে?';

  @override
  String get faq3A =>
      'আপনি অনুমতি না দিলে শুধু আপনি। বেছে নিতে পারেন: সাইন-ইন করা সবাই, যাচাইকৃত BRACU সদস্যরা, অথবা শুধু আপনি।';

  @override
  String get faq4Q => 'আমার তথ্যের কী হয়?';

  @override
  String get faq4A =>
      'নিরাপদে রাখা হয় এবং শুধু আপনার সম্মতি দেওয়া উদ্দেশ্যেই ব্যবহার হয়। গোপনীয়তা নীতি পড়ুন, অথবা মুছে ফেলতে OCSAR-কে বলুন।';

  @override
  String get landingFooter =>
      'OCSAR, ব্র্যাক ইউনিভার্সিটির জন্য পাইলট সংস্করণ। সুবিধাগুলো ধাপে ধাপে চালু হচ্ছে।';

  @override
  String get landingCtaBottom => 'যোগ দিতে প্রস্তুত?';

  @override
  String get importResumeButton => 'Import from resume';

  @override
  String get resumeTitle => 'Import from resume';

  @override
  String get resumeIntro =>
      'Upload your resume as a PDF, a Word file (.docx) or a photo. It is read on our own server and we suggest profile fields. You review everything before anything is saved.';

  @override
  String get resumeConsentNote =>
      'This needs the \"AI processing\" consent in your privacy settings.';

  @override
  String get resumeOpenPrivacy => 'Open privacy settings';

  @override
  String get resumeChoose => 'Choose a file';

  @override
  String get resumeUploading => 'Uploading...';

  @override
  String get resumeReading => 'Reading your resume. This can take a minute.';

  @override
  String get resumeReviewTitle => 'Review the suggestions';

  @override
  String get resumeReviewHelp =>
      'Untick anything that is wrong. Nothing is saved until you press Apply.';

  @override
  String get resumeHeadlineLabel => 'Headline';

  @override
  String get resumeLinkedinLabel => 'LinkedIn';

  @override
  String get resumeGithubLabel => 'GitHub';

  @override
  String get resumeEducationLabel => 'Education';

  @override
  String get resumeWorkLabel => 'Work';

  @override
  String get resumeSkillsLabel => 'Skills';

  @override
  String resumeFound(String line) {
    return 'Found: $line';
  }

  @override
  String resumeUnmatched(String names) {
    return 'Not in our skill list, so not added: $names';
  }

  @override
  String get resumeNothingFound => 'We could not find anything to suggest.';

  @override
  String get resumeApply => 'Apply selected';

  @override
  String get resumeStartOver => 'Start over';

  @override
  String resumeDone(int count) {
    return 'Added $count items to your profile.';
  }

  @override
  String get resumeBackToProfile => 'Back to my profile';

  @override
  String get errResumeConsent =>
      'Turn on \"AI processing\" in your privacy settings first.';

  @override
  String get errResumeLimit =>
      'You reached today\'s limit of 5 resumes. Try again tomorrow.';

  @override
  String get errResumeType =>
      'Only PDF, .docx, PNG and JPG files are accepted.';

  @override
  String get errResumeTooLarge => 'That file is larger than 10 MB.';

  @override
  String get errResumeNoText => 'We could not find readable text in that file.';

  @override
  String get errResumeUnreadable =>
      'That file could not be opened. Is it damaged or password protected?';

  @override
  String get errResumeOcr =>
      'Reading photos and scans is not set up on this server yet. Try a text PDF or a Word file.';

  @override
  String get errResumeModel =>
      'The reading service is not available right now. Try again later.';

  @override
  String get errResumeTimeout =>
      'This is taking too long. Try again in a few minutes.';

  @override
  String get hubForum => 'প্রশ্নোত্তর ফোরাম';

  @override
  String get hubForumSub => 'প্রশ্ন করুন এবং অন্যদের উত্তর দিন';

  @override
  String get hubModeration => 'মডারেশন তালিকা';

  @override
  String get hubModerationSub => 'শুধু কর্মীদের জন্য: রিপোর্ট করা পোস্ট';

  @override
  String get forumTitle => 'প্রশ্নোত্তর ফোরাম';

  @override
  String get forumSearchHint => 'প্রশ্ন খুঁজুন';

  @override
  String get forumTabNewest => 'নতুন';

  @override
  String get forumTabTop => 'সেরা';

  @override
  String get forumTabUnanswered => 'উত্তরহীন';

  @override
  String get forumAskButton => 'প্রশ্ন করুন';

  @override
  String get forumEmpty => 'এখনও কোনো প্রশ্ন নেই। প্রথম প্রশ্নটি আপনিই করুন।';

  @override
  String get forumEmptySearch => 'আপনার খোঁজের সাথে মেলে এমন কোনো প্রশ্ন নেই।';

  @override
  String get forumRetry => 'আবার চেষ্টা করুন';

  @override
  String forumAnswerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি উত্তর',
      one: '১টি উত্তর',
      zero: 'এখনও কোনো উত্তর নেই',
    );
    return '$_temp0';
  }

  @override
  String get forumAlumniBadge => 'অ্যালামনাই';

  @override
  String get forumAnonymous => 'বেনামী';

  @override
  String get forumEdited => 'সম্পাদিত';

  @override
  String get forumAccepted => 'গৃহীত উত্তর';

  @override
  String get forumAcceptButton => 'এই উত্তরটি গ্রহণ করুন';

  @override
  String get forumUpvote => 'পক্ষে ভোট';

  @override
  String get forumDownvote => 'বিপক্ষে ভোট';

  @override
  String get forumYourAnswer => 'আপনার উত্তর';

  @override
  String get forumPostAnswer => 'উত্তর দিন';

  @override
  String get forumAddComment => 'মন্তব্য লিখুন';

  @override
  String get forumPostComment => 'মন্তব্য করুন';

  @override
  String get forumEdit => 'সম্পাদনা';

  @override
  String get forumDelete => 'মুছুন';

  @override
  String get forumReport => 'রিপোর্ট';

  @override
  String get forumSave => 'সংরক্ষণ';

  @override
  String get forumCancel => 'বাতিল';

  @override
  String get forumDeleteConfirm => 'এটি মুছবেন? এটি আর ফেরানো যাবে না।';

  @override
  String get forumReportTitle => 'কেন রিপোর্ট করছেন?';

  @override
  String get forumReasonScam => 'প্রতারণা';

  @override
  String get forumReasonSpam => 'স্প্যাম';

  @override
  String get forumReasonHarassment => 'হয়রানি';

  @override
  String get forumReasonWrongInfo => 'ভুল তথ্য';

  @override
  String get forumReasonOther => 'অন্যান্য';

  @override
  String get forumNoticePosted => 'পোস্ট হয়েছে।';

  @override
  String get forumNoticeReported => 'ধন্যবাদ। কর্মীরা এটি দেখবেন।';

  @override
  String get forumNoticeDeleted => 'মুছে ফেলা হয়েছে।';

  @override
  String get forumNoticeEdited => 'সংরক্ষিত হয়েছে।';

  @override
  String get forumNoticeResolved => 'সম্পন্ন।';

  @override
  String get forumErrRateLimited =>
      'আজকের সীমায় পৌঁছে গেছেন। আগামীকাল আবার চেষ্টা করুন।';

  @override
  String get forumErrNotAllowed => 'এটি করার অনুমতি আপনার নেই।';

  @override
  String get forumErrNotFound => 'এই পোস্টটি আর পাওয়া যাচ্ছে না।';

  @override
  String get forumErrInvalid => 'আপনি যা লিখেছেন তা দেখে আবার চেষ্টা করুন।';

  @override
  String get forumErrAlreadyReported => 'আপনি আগেই এটি রিপোর্ট করেছেন।';

  @override
  String get forumErrNetwork =>
      'সার্ভারে পৌঁছানো যাচ্ছে না। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get forumErrUnknown => 'কিছু ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get askTitle => 'প্রশ্ন করুন';

  @override
  String get askTitleLabel => 'শিরোনাম';

  @override
  String get askBodyLabel => 'বিস্তারিত (ঐচ্ছিক)';

  @override
  String get askTagsLabel => 'ট্যাগ (সর্বোচ্চ ৫টি)';

  @override
  String get askAnonymousLabel => 'বেনামে পোস্ট করুন';

  @override
  String get askAnonymousExplain =>
      'অন্য সদস্যরা আপনার নাম দেখতে পাবে না। প্রশ্নটি রিপোর্ট হলে কর্মীরা দেখতে পারবেন।';

  @override
  String get askSubmit => 'প্রশ্ন পোস্ট করুন';

  @override
  String get askTitleTooShort => 'শিরোনামে কমপক্ষে ১০টি অক্ষর লাগবে।';

  @override
  String get askTitleTooLong => 'শিরোনামে সর্বোচ্চ ২৫০টি অক্ষর থাকতে পারে।';

  @override
  String get askBodyTooLong => 'বিস্তারিতে সর্বোচ্চ ১০০০০টি অক্ষর থাকতে পারে।';

  @override
  String get askTooManyTags => 'সর্বোচ্চ ৫টি ট্যাগ বেছে নিতে পারবেন।';

  @override
  String get modTitle => 'মডারেশন তালিকা';

  @override
  String get modEmpty => 'কোনো রিপোর্ট অপেক্ষায় নেই।';

  @override
  String get modDismiss => 'বাতিল করুন';

  @override
  String get modRemove => 'সরিয়ে দিন';

  @override
  String get modRestore => 'ফিরিয়ে আনুন';

  @override
  String get modReveal => 'লেখকের পরিচয় দেখুন';

  @override
  String get modRevealConfirm =>
      'লেখকের পরিচয় দেখলে তা অডিট লগে লেখা থাকবে। চালিয়ে যাবেন?';

  @override
  String modRevealed(String name) {
    return 'লেখক: $name';
  }

  @override
  String modReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিপোর্ট',
      one: '১টি রিপোর্ট',
    );
    return '$_temp0';
  }

  @override
  String get modAnonymousQuestion => 'বেনামী প্রশ্ন';

  @override
  String get modNoteLabel => 'নোট (ঐচ্ছিক)';

  @override
  String get modTagsTitle => 'ট্যাগ';

  @override
  String get modTagHint => 'নতুন ট্যাগের নাম';

  @override
  String get modTagAdd => 'ট্যাগ যোগ করুন';

  @override
  String get modTagRetire => 'বন্ধ করুন';

  @override
  String get modTagActivate => 'চালু করুন';

  @override
  String get pfAdd => 'যোগ করুন';

  @override
  String get pfBio => 'আমার সম্পর্কে';

  @override
  String get pfBloodGroup => 'রক্তের গ্রুপ';

  @override
  String get pfChangePhoto => 'ছবি বদলান';

  @override
  String pfCompleteness(int score) {
    return 'প্রোফাইল $score% সম্পূর্ণ';
  }

  @override
  String get pfContactEmail => 'যোগাযোগের ইমেইল';

  @override
  String get pfCurrentlyWorking => 'আমি এখানে কাজ করছি';

  @override
  String get pfCvAutofillNote =>
      'সিভি আমদানি করলে ফর্ম পূরণ হবে, আপনি যাচাই করবেন। সংরক্ষণ চাপার আগে কিছু সংরক্ষিত হয় না।';

  @override
  String get pfCvHave => 'সিভি আপলোড করা আছে';

  @override
  String get pfCvNone => 'এখনও সিভি আপলোড হয়নি';

  @override
  String get pfCvOpen => 'সিভি খুলুন';

  @override
  String get pfCvReplace => 'সিভি বদলান';

  @override
  String get pfCvRules =>
      'শুধু পিডিএফ, সর্বোচ্চ ৫ এমবি। শুধু আপনি ও স্টাফ খুলতে পারবেন।';

  @override
  String get pfCvUpload => 'সিভি আপলোড';

  @override
  String get pfDelete => 'মুছুন';

  @override
  String get pfDescription => 'বিবরণ';

  @override
  String get pfDob => 'জন্ম তারিখ';

  @override
  String get pfEdit => 'সম্পাদনা';

  @override
  String get pfEduCgpa => 'সিজিপিএ';

  @override
  String get pfEduClass => 'শ্রেণি বা গ্রেড';

  @override
  String get pfEduDegree => 'ডিগ্রি';

  @override
  String get pfEduInstitution => 'প্রতিষ্ঠান';

  @override
  String get pfEduPassingYear => 'পাসের বছর';

  @override
  String get pfEduProgram => 'প্রোগ্রাম বা বিষয়';

  @override
  String get pfEduVerifyNote =>
      'ব্র্যাক বিশ্ববিদ্যালয়ের তথ্য স্টাফ যাচাই করতে পারেন।';

  @override
  String get pfErrBioLong => '৫০০ অক্ষরের মধ্যে রাখুন';

  @override
  String get pfErrCgpa => '০ থেকে ৪.০০ এর মধ্যে সংখ্যা দিন';

  @override
  String get pfErrDateOrder => 'শেষের তারিখ শুরুর পরে হতে হবে';

  @override
  String get pfErrDescriptionLong => '৫০০ অক্ষরের মধ্যে রাখুন';

  @override
  String get pfErrDob => 'সঠিক জন্ম তারিখ দিন';

  @override
  String get pfErrEmail => 'সঠিক ইমেইল ঠিকানা দিন';

  @override
  String get pfErrFileSize => 'ফাইল ৫ এমবির বেশি';

  @override
  String get pfErrFileType => 'শুধু পিডিএফ ফাইল চলবে';

  @override
  String get pfErrHeadlineLong => '১৬০ অক্ষরের মধ্যে রাখুন';

  @override
  String get pfErrObjectiveLong => '৩০০ অক্ষরের মধ্যে রাখুন';

  @override
  String get pfErrPhone => 'সঠিক ফোন নম্বর দিন';

  @override
  String get pfErrRequired => 'এই ঘরটি পূরণ করতে হবে';

  @override
  String get pfErrTooManySkills => 'সর্বোচ্চ ৩০টি দক্ষতা যোগ করা যায়';

  @override
  String get pfErrUrl => 'লিংক https:// দিয়ে শুরু হতে হবে';

  @override
  String get pfErrYear => 'সঠিক বছর দিন';

  @override
  String get pfErrYearOrder => 'শেষ বছর শুরুর বছরের আগে হতে পারে না';

  @override
  String get pfFullName => 'পূর্ণ নাম';

  @override
  String get pfGender => 'লিঙ্গ';

  @override
  String get pfGenderFemale => 'নারী';

  @override
  String get pfGenderMale => 'পুরুষ';

  @override
  String get pfGenderOther => 'অন্যান্য';

  @override
  String get pfGithub => 'গিটহাব';

  @override
  String get pfJobCompany => 'প্রতিষ্ঠান';

  @override
  String get pfJobDepartment => 'বিভাগ';

  @override
  String get pfJobDuties => 'দায়িত্ব';

  @override
  String get pfJobEnd => 'শেষের তারিখ';

  @override
  String get pfJobPosition => 'পদ';

  @override
  String get pfJobStart => 'শুরুর তারিখ';

  @override
  String get pfLangBasic => 'প্রাথমিক';

  @override
  String get pfLangFluent => 'সাবলীল';

  @override
  String get pfLangGood => 'ভালো';

  @override
  String get pfLangName => 'ভাষা';

  @override
  String get pfLangRead => 'পড়া';

  @override
  String get pfLangSpeak => 'বলা';

  @override
  String get pfLangWrite => 'লেখা';

  @override
  String get pfLevelHidden => 'শুধু আমি';

  @override
  String get pfLevelMembers => 'সদস্যরা';

  @override
  String get pfLevelPublic => 'সবাই';

  @override
  String get pfLink => 'লিংক';

  @override
  String get pfLinkedin => 'লিংকডইন';

  @override
  String get pfLinksHttps => 'লিংক https:// দিয়ে শুরু হতে হবে';

  @override
  String get pfListEmpty => 'এখনও কিছু যোগ করা হয়নি';

  @override
  String get pfMemberTitle => 'সদস্যের প্রোফাইল';

  @override
  String get pfMissing => 'এখনও বাকি';

  @override
  String get pfNationality => 'জাতীয়তা';

  @override
  String get pfNothingYet => 'এখনও দেখানোর কিছু নেই';

  @override
  String get pfObjective => 'ক্যারিয়ার লক্ষ্য';

  @override
  String get pfOngoing => 'চলমান';

  @override
  String get pfOpenHiring => 'নিয়োগ';

  @override
  String get pfOpenInternships => 'ইন্টার্নশিপ';

  @override
  String get pfOpenMentoring => 'মেন্টরিং';

  @override
  String get pfOpenReferrals => 'রেফারেল';

  @override
  String get pfOpenTo => 'আগ্রহী';

  @override
  String get pfPhone => 'ফোন';

  @override
  String get pfPortfolio => 'পোর্টফোলিও';

  @override
  String get pfPrTitle => 'প্রকল্পের নাম';

  @override
  String get pfRefContact => 'যোগাযোগ';

  @override
  String get pfRefName => 'নাম';

  @override
  String get pfRefOrganization => 'প্রতিষ্ঠান';

  @override
  String get pfRefPrivateNote => 'রেফারেন্স শুধু আপনি ও স্টাফ দেখতে পান।';

  @override
  String get pfRefRelation => 'সম্পর্ক';

  @override
  String get pfReligion => 'ধর্ম';

  @override
  String get pfSecContact => 'যোগাযোগ';

  @override
  String get pfSecCv => 'সিভি';

  @override
  String get pfSecEducation => 'শিক্ষাগত যোগ্যতা';

  @override
  String get pfSecEmployment => 'কর্মজীবন';

  @override
  String get pfSecLanguages => 'ভাষা';

  @override
  String get pfSecObjective => 'ক্যারিয়ার লক্ষ্য';

  @override
  String get pfSecPersonal => 'ব্যক্তিগত তথ্য';

  @override
  String get pfSecProjects => 'প্রকল্প';

  @override
  String get pfSecReferences => 'রেফারেন্স';

  @override
  String get pfSecSkills => 'দক্ষতা';

  @override
  String get pfSecTraining => 'প্রশিক্ষণ ও সনদ';

  @override
  String get pfSkillBeginner => 'শিক্ষানবিশ';

  @override
  String pfSkillCount(int count, int max) {
    return '$maxটির মধ্যে $countটি দক্ষতা';
  }

  @override
  String get pfSkillExpert => 'বিশেষজ্ঞ';

  @override
  String get pfSkillIntermediate => 'মধ্যম';

  @override
  String get pfSkillSearch => 'দক্ষতা খুঁজুন বা যোগ করুন';

  @override
  String get pfTrAttach => 'সনদ সংযুক্ত করুন (ঐচ্ছিক)';

  @override
  String get pfTrAttached => 'সনদ সংযুক্ত';

  @override
  String get pfTrProvider => 'প্রদানকারী';

  @override
  String get pfTrTitle => 'প্রশিক্ষণের নাম';

  @override
  String get pfVerifiedByStaff => 'স্টাফ যাচাই করেছেন';

  @override
  String get pfYear => 'বছর';

  @override
  String get opTitle => 'সুযোগ';

  @override
  String get opSearchHint => 'চাকরি, ইন্টার্নশিপ, বৃত্তি খুঁজুন';

  @override
  String get opFilters => 'ফিল্টার';

  @override
  String get opClear => 'মুছুন';

  @override
  String get opApplyFilters => 'প্রয়োগ';

  @override
  String get opLocation => 'অবস্থান';

  @override
  String get opRemote => 'রিমোট';

  @override
  String get opHasReferral => 'রেফারেল সম্ভব';

  @override
  String get opDeadlineSoon => '৭ দিনের মধ্যে শেষ তারিখ';

  @override
  String get opSortNewest => 'নতুন';

  @override
  String get opSortDeadline => 'শেষ তারিখ';

  @override
  String get opEmpty => 'কোনো সুযোগ মেলেনি।';

  @override
  String get opRetry => 'আবার চেষ্টা করুন';

  @override
  String get opPostButton => 'পোস্ট';

  @override
  String get opMyPosts => 'আমার পোস্ট';

  @override
  String get opTypeJob => 'চাকরি';

  @override
  String get opTypeInternship => 'ইন্টার্নশিপ';

  @override
  String get opTypeScholarship => 'বৃত্তি';

  @override
  String get opTypeFellowship => 'ফেলোশিপ';

  @override
  String get opTypeHackathon => 'হ্যাকাথন';

  @override
  String opDeadlineOn(String date) {
    return 'শেষ তারিখ $date';
  }

  @override
  String get opDetailTitle => 'সুযোগ';

  @override
  String get opSkillsRequired => 'চাওয়া দক্ষতা';

  @override
  String opMinCgpaIs(String value) {
    return 'ন্যূনতম সিজিপিএ: $value';
  }

  @override
  String opDegreeIs(String degree) {
    return 'ডিগ্রি: $degree';
  }

  @override
  String opFitScore(int score) {
    return 'মিল $score%';
  }

  @override
  String opMissingSkills(String skills) {
    return 'নেই: $skills';
  }

  @override
  String get opNotEligible => 'সিজিপিএ বা ডিগ্রির শর্ত পূরণ নাও হতে পারে।';

  @override
  String get opEligibilityUnknown =>
      'যোগ্যতা দেখতে প্রোফাইলে সিজিপিএ ও ডিগ্রি যোগ করুন।';

  @override
  String get opApply => 'আবেদন করুন';

  @override
  String get opAskReferral => 'রেফারেল চান';

  @override
  String get opShare => 'শেয়ার';

  @override
  String get opReport => 'রিপোর্ট';

  @override
  String get opReported => 'ধন্যবাদ। স্টাফ পোস্টটি দেখবেন।';

  @override
  String get opLeavingTitle => 'আপনি অ্যাপ ছেড়ে যাচ্ছেন';

  @override
  String get opLeavingBody =>
      'এই লিংক পোস্টদাতার, ওসিএসএআরের নয়। আবেদনের জন্য কখনো টাকা দেবেন না, আর এনআইডি, পাসপোর্ট, ব্যাংকের তথ্য বা ওটিপি দেবেন না।';

  @override
  String get opContinue => 'চালিয়ে যান';

  @override
  String get opCancel => 'বাতিল';

  @override
  String get opReportTitle => 'কেন রিপোর্ট করছেন?';

  @override
  String get opReasonScam => 'প্রতারণা মনে হচ্ছে';

  @override
  String get opReasonSpam => 'স্প্যাম';

  @override
  String get opReasonWrong => 'ভুল তথ্য';

  @override
  String get opReasonHarass => 'হয়রানি';

  @override
  String get opReasonOther => 'অন্যান্য';

  @override
  String get opDisclaimer =>
      'একজন সদস্য পোস্ট করেছেন এবং ওসিএসএআর স্টাফ অনুমোদন করেছেন। ওসিএসএআর কোনো নিয়োগকর্তার গ্যারান্টি দেয় না।';

  @override
  String get opPostTitle => 'সুযোগ পোস্ট করুন';

  @override
  String get opEditTitle => 'পোস্ট সম্পাদনা';

  @override
  String get opReviewNotice =>
      'অন্যরা দেখার আগে ওসিএসএআর স্টাফ প্রতিটি পোস্ট যাচাই করেন।';

  @override
  String get opFieldTitle => 'শিরোনাম';

  @override
  String get opFieldOrganization => 'প্রতিষ্ঠান';

  @override
  String get opFieldDescription => 'বিবরণ';

  @override
  String get opFieldSkills => 'প্রয়োজনীয় দক্ষতা';

  @override
  String get opFieldSkillsHelp => 'কমা দিয়ে আলাদা করুন';

  @override
  String get opFieldMinCgpa => 'ন্যূনতম সিজিপিএ (ঐচ্ছিক)';

  @override
  String get opFieldDegree => 'ডিগ্রি (ঐচ্ছিক)';

  @override
  String get opFieldDeadline => 'শেষ তারিখ (ঐচ্ছিক)';

  @override
  String get opFieldLink => 'আবেদনের লিংক';

  @override
  String get opFieldLinkHelp => 'শুধু https। bit.ly-এর মতো ছোট লিংক চলবে না।';

  @override
  String get opFieldEmail => 'আবেদনের ইমেইল';

  @override
  String get opFieldHasReferral => 'এই পোস্টের জন্য আমি রেফারেল দিতে পারি';

  @override
  String get opIssueTitleShort => 'শিরোনামে কমপক্ষে ৫ অক্ষর লাগবে।';

  @override
  String get opIssueTitleLong => 'শিরোনাম বেশি বড়।';

  @override
  String get opIssueOrganization => 'প্রতিষ্ঠানের নাম দিন।';

  @override
  String get opIssueDescShort => 'বিবরণে কমপক্ষে ২০ অক্ষর লাগবে।';

  @override
  String get opIssueDescLong => 'বিবরণ বেশি বড়।';

  @override
  String get opIssueSkills => 'সর্বোচ্চ ১৫টি দক্ষতা।';

  @override
  String get opIssueCgpa => 'সিজিপিএ ০ থেকে ৪ এর মধ্যে হতে হবে।';

  @override
  String get opIssueDeadline => 'শেষ তারিখ ভবিষ্যতের হতে হবে।';

  @override
  String get opIssueContact => 'আবেদনের লিংক বা ইমেইল দিন।';

  @override
  String get opPreview => 'প্রিভিউ';

  @override
  String get opPreviewHint => 'অনুমোদনের পর পোস্টটি এমন দেখাবে।';

  @override
  String get opBackToForm => 'ফিরে যান';

  @override
  String get opSubmit => 'যাচাইয়ের জন্য পাঠান';

  @override
  String get opSubmitted =>
      'পাঠানো হয়েছে। স্টাফ যাচাই করবেন, আপনি নোটিফিকেশন পাবেন।';

  @override
  String get opMyPostsEmpty => 'আপনার এখনও কোনো পোস্ট নেই।';

  @override
  String get opStatusPending => 'অপেক্ষমাণ';

  @override
  String get opStatusApproved => 'অনুমোদিত';

  @override
  String get opStatusRejected => 'প্রত্যাখ্যাত';

  @override
  String get opStatusFlagged => 'যাচাইয়ের অধীনে';

  @override
  String get opStatusRemoved => 'সরানো হয়েছে';

  @override
  String get opStatusClosed => 'বন্ধ';

  @override
  String opRejectedBecause(String reason) {
    return 'কারণ: $reason';
  }

  @override
  String get opWaitingReview => 'স্টাফের যাচাইয়ের অপেক্ষায়।';

  @override
  String get opEdit => 'সম্পাদনা';

  @override
  String get opClosePost => 'বন্ধ করুন';

  @override
  String get opModerationTitle => 'সুযোগ যাচাই';

  @override
  String get opQueueEmpty => 'যাচাই করার কিছু নেই।';

  @override
  String get opApprove => 'অনুমোদন';

  @override
  String get opReject => 'প্রত্যাখ্যান';

  @override
  String get opHold => 'স্থগিত';

  @override
  String get opRejectTitle => 'পোস্ট প্রত্যাখ্যান';

  @override
  String get opRejectReason => 'কারণ (আবশ্যক)';

  @override
  String get opBack => 'ফিরে যান';

  @override
  String opScamScore(String score) {
    return 'প্রতারণার ইঙ্গিত $score';
  }

  @override
  String opReports(int count) {
    return '$countটি রিপোর্ট';
  }

  @override
  String get opSignalFee => 'ফি চায়';

  @override
  String get opSignalChat => 'শুধু চ্যাট অ্যাপ';

  @override
  String get opSignalCompany => 'অচেনা প্রতিষ্ঠান';

  @override
  String get opSignalSensitive => 'আইডি বা ব্যাংকের তথ্য চায়';

  @override
  String get opSignalPressure => 'তাড়া দেওয়ার ভাষা';

  @override
  String get opSignalTooGood => 'অবিশ্বাস্য প্রতিশ্রুতি';

  @override
  String get opSettingsTitle => 'কে পোস্ট করতে পারবে';

  @override
  String get opSettingsHelp => 'কে সুযোগ পোস্ট করতে পারবে তা বেছে নিন।';

  @override
  String get opModeVerified => 'যেকোনো যাচাইকৃত সদস্য';

  @override
  String get opModeAlumni => 'অ্যালামনাই ও স্টাফ';

  @override
  String get opModeStaff => 'শুধু স্টাফ';

  @override
  String get opSettingsSaved => 'সংরক্ষিত।';

  @override
  String get opErrNotAllowed => 'আপনি এটি করতে পারবেন না।';

  @override
  String get opErrLimit =>
      'সীমা ছুঁয়েছেন। একটি খোলা অনুরোধ শেষ বা প্রত্যাহার করুন, অথবা কাল আবার চেষ্টা করুন।';

  @override
  String get opErrNotFound => 'এই পোস্ট বা অনুরোধ পাওয়া যাচ্ছে না।';

  @override
  String get opErrNetwork => 'সংযোগ নেই। আবার চেষ্টা করুন।';

  @override
  String get opErrUnknown => 'কিছু একটা ভুল হয়েছে।';

  @override
  String get opErrInvalid => 'ফর্মটি দেখে নিন।';

  @override
  String get opErrLink =>
      'লিংক https:// দিয়ে শুরু হতে হবে; ছোট লিংক বা আইপি ঠিকানা চলবে না।';

  @override
  String get opErrEmail => 'সঠিক ইমেইল ঠিকানা দিন।';

  @override
  String get opErrCandidate => 'এই ব্যক্তির কাছে রেফারেল চাওয়া যাবে না।';

  @override
  String get opErrResume => 'আপনার নিজের আপলোড করা ফাইল বেছে নিন।';

  @override
  String get opErrDuplicate =>
      'এই পোস্টের জন্য আপনি আগেই এই ব্যক্তিকে অনুরোধ করেছেন।';

  @override
  String get opErrTransition => 'এই পরিবর্তন অনুমোদিত নয়।';

  @override
  String get opErrReason => 'কারণ দিতে হবে।';

  @override
  String get opErrHasReferral => 'শুধু অ্যালামনাই রেফারেল দিতে পারেন।';

  @override
  String get opErrAlreadyReported => 'আপনি আগেই এটি রিপোর্ট করেছেন।';

  @override
  String get rfRequestTitle => 'রেফারেল চান';

  @override
  String get rfChoosePerson => 'কাকে অনুরোধ করবেন?';

  @override
  String get rfReasonPoster => 'পোস্ট করেছেন';

  @override
  String get rfReasonColleague => 'সেখানে কাজ করেন';

  @override
  String get rfChooseResume => 'ফাইল সংযুক্ত করুন';

  @override
  String get rfNoResume => 'আপনার এখনও কোনো সিভি আপলোড করা নেই।';

  @override
  String get rfUploadCv => 'সিভি আপলোড';

  @override
  String get rfMessage => 'বার্তা (ঐচ্ছিক)';

  @override
  String get rfMessageHelp => 'সর্বোচ্চ ৫০০ অক্ষর';

  @override
  String get rfIssueCandidate => 'একজনকে বেছে নিন।';

  @override
  String get rfIssueResume => 'একটি ফাইল সংযুক্ত করুন।';

  @override
  String get rfIssueMessage => 'বার্তা বেশি বড়।';

  @override
  String get rfSend => 'অনুরোধ পাঠান';

  @override
  String get rfRequestSent => 'অনুরোধ পাঠানো হয়েছে।';

  @override
  String get rfNoCandidates => 'এই পোস্টের জন্য কাউকে অনুরোধ করা যায় না।';

  @override
  String get rfMyReferrals => 'আমার রেফারেল';

  @override
  String get rfMineEmpty => 'আপনি কোনো রেফারেল চাননি।';

  @override
  String rfAskedPerson(String name) {
    return 'অনুরোধ: $name';
  }

  @override
  String get rfWithdraw => 'প্রত্যাহার';

  @override
  String get rfStatusRequested => 'অনুরোধ করা হয়েছে';

  @override
  String get rfStatusReferred => 'রেফার করা হয়েছে';

  @override
  String get rfStatusInterview => 'ইন্টারভিউ';

  @override
  String get rfStatusOffer => 'অফার';

  @override
  String get rfStatusRejected => 'নির্বাচিত হননি';

  @override
  String get rfStatusWithdrawn => 'প্রত্যাহার করা';

  @override
  String get rfStatusDeclined => 'প্রত্যাখ্যাত';

  @override
  String get rfInboxTitle => 'রেফারেল অনুরোধ';

  @override
  String get rfInboxEmpty => 'এখনও কোনো অনুরোধ নেই।';

  @override
  String rfForPost(String title) {
    return 'পোস্ট: $title';
  }

  @override
  String get rfOpenResume => 'রিজিউমে খুলুন';

  @override
  String get rfMoveReferred => 'আমি রেফার করেছি';

  @override
  String get rfMoveDeclined => 'প্রত্যাখ্যান';

  @override
  String get rfMoveInterview => 'ইন্টারভিউ শুরু';

  @override
  String get rfMoveOffer => 'অফার পেয়েছেন';

  @override
  String get rfMoveRejected => 'নির্বাচিত হননি';

  @override
  String get rfPlacementsTitle => 'প্লেসমেন্ট';

  @override
  String get rfPlacementsHelp => 'শুধু যাচাইকৃত প্লেসমেন্ট গোনা হয়।';

  @override
  String get rfPlacementsEmpty => 'অপেক্ষায় কিছু নেই।';

  @override
  String rfVia(String name) {
    return '$name-এর মাধ্যমে';
  }

  @override
  String get rfCreatePlacement => 'তৈরি করুন';

  @override
  String get rfVerifyPlacement => 'যাচাই করুন';

  @override
  String get hubOpportunities => 'সুযোগ';

  @override
  String get hubMyReferrals => 'আমার রেফারেল';

  @override
  String get hubReferralInbox => 'রেফারেল অনুরোধ';

  @override
  String get hubOppModeration => 'সুযোগ যাচাই';

  @override
  String get hubPlacements => 'প্লেসমেন্ট';

  @override
  String get hubOppSettings => 'কে পোস্ট করতে পারবে';

  @override
  String get lpNavFeatures => 'ফিচার';

  @override
  String get lpNavHow => 'কীভাবে কাজ করে';

  @override
  String get lpNavFaq => 'প্রশ্নোত্তর';

  @override
  String get lpHeroBadge => 'পাইলট · ব্র্যাক বিশ্ববিদ্যালয়';

  @override
  String get lpTabOpps => 'সুযোগ';

  @override
  String get lpTabReferral => 'রেফারেল';

  @override
  String get lpTabForum => 'প্রশ্নোত্তর ফোরাম';

  @override
  String get lpTabProfile => 'প্রোফাইল';

  @override
  String get lpSample => 'নমুনা তথ্য, আসল মানুষ নয়';

  @override
  String get lpTryIt => 'অ্যাপের প্রিভিউ দেখতে একটি ট্যাবে চাপুন';

  @override
  String get lpFit => 'ফিট স্কোর';

  @override
  String get lpMockJob => 'জুনিয়র ব্যাকএন্ড ডেভেলপার';

  @override
  String get lpMockOrg => 'স্যাম্পল কোম্পানি লিমিটেড · ঢাকা';

  @override
  String get lpMockMatch => 'আপনার দক্ষতার সাথে মেলে: Python, SQL';

  @override
  String get lpMockApply => 'আবেদন করুন';

  @override
  String get lpMockAsk => 'রেফারেল চান';

  @override
  String get lpStep1 => 'অনুরোধ';

  @override
  String get lpStep2 => 'রেফার করা হয়েছে';

  @override
  String get lpStep3 => 'ইন্টারভিউ';

  @override
  String get lpStep4 => 'অফার';

  @override
  String get lpMockRefTitle => 'আপনার রেফারেল অনুরোধ';

  @override
  String get lpMockRefNote => 'একজন অ্যালামনা আপনার সিভি তার টিমে দিয়েছেন।';

  @override
  String get lpMockQuestion =>
      'সফটওয়্যার ইন্টার্নশিপ ইন্টারভিউয়ের জন্য কীভাবে প্রস্তুতি নেব?';

  @override
  String get lpMockAnswers => '৩টি উত্তর · ১টি একজন অ্যালামনার';

  @override
  String get lpMockName => 'ফেক স্টুডেন্ট';

  @override
  String get lpMockHeadline => 'সিএসই শিক্ষার্থী · Python, Flutter';

  @override
  String get lpMockStrength => 'প্রোফাইলের পূর্ণতা';

  @override
  String get lpPill1 => 'শুধু যাচাই করা সদস্য';

  @override
  String get lpPill2 => 'স্টাফ-অনুমোদিত পোস্ট';

  @override
  String get lpPill3 => 'আপনার তথ্য কে দেখবে তা আপনি ঠিক করেন';

  @override
  String get navHome => 'হোম';

  @override
  String get navOpportunities => 'সুযোগ';

  @override
  String get navForum => 'ফোরাম';

  @override
  String get navReferrals => 'রেফারেল';

  @override
  String get navProfile => 'প্রোফাইল';

  @override
  String get navDarkMode => 'ডার্ক মোড';

  @override
  String dashGreeting(String name) {
    return 'স্বাগতম, $name';
  }

  @override
  String get dashSubtitle => 'আপনার নেটওয়ার্কে এখন যা চলছে।';

  @override
  String get dashStrength => 'প্রোফাইলের পূর্ণতা';

  @override
  String get dashComplete => 'প্রোফাইল সম্পূর্ণ করুন';

  @override
  String get dashOpenReferrals => 'চলমান রেফারেল';

  @override
  String get dashOpenOpps => 'খোলা সুযোগ';

  @override
  String get dashLatest => 'সাম্প্রতিক সুযোগ';

  @override
  String get dashSeeAll => 'সব দেখুন';

  @override
  String get dashQuick => 'দ্রুত কাজ';

  @override
  String get dashStaff => 'স্টাফ টুল';

  @override
  String get dashNoOpps => 'এখনও কোনো সুযোগ নেই।';

  @override
  String get dashYou => 'আপনি';

  @override
  String get pfAbout => 'পরিচিতি';

  @override
  String get pfStrength => 'প্রোফাইলের পূর্ণতা';

  @override
  String get pfVerifiedMember => 'যাচাই করা সদস্য';

  @override
  String get pfAddInfo => 'যোগ করুন';

  @override
  String get pfLocation => 'অবস্থান';

  @override
  String get pfContactLinks => 'লিংক';

  @override
  String get sendResetLink => 'রিসেট লিংক পাঠান';

  @override
  String get backToSignIn => 'সাইন ইনে ফিরুন';

  @override
  String get offersTitle => 'আমি যা দিতে পারি';

  @override
  String get offersHelp =>
      'শিক্ষার্থীরা আপনার কাছে কী চাইতে পারবে তা বেছে নিন। যেকোনো সময় বদলাতে পারবেন।';

  @override
  String get offerReferrals => 'রেফারেল';

  @override
  String get offerReferralsSub =>
      'শিক্ষার্থীরা কোনো পদের জন্য আপনার রেফারেল চাইতে পারে।';

  @override
  String get offerMeetings => 'মিটিং';

  @override
  String get offerMeetingsSub => 'শিক্ষার্থীরা ছোট মিটিং চাইতে পারে।';

  @override
  String get offerMentoring => 'মেন্টরিং';

  @override
  String get offerMentoringSub =>
      'অল্প কয়েকজন শিক্ষার্থীকে ধারাবাহিক দিকনির্দেশনা।';

  @override
  String get offerResumeReview => 'রেজিউমে রিভিউ';

  @override
  String get offerResumeReviewSub =>
      'শিক্ষার্থীর সিভি বা স্টেটমেন্ট অফ পারপাস দেখে দেওয়া।';

  @override
  String get offerTalks => 'বক্তব্য দেওয়া';

  @override
  String get offerTalksSub => 'ওসিএসএআরের অনুষ্ঠানে কথা বলা।';

  @override
  String get offersSave => 'সংরক্ষণ';

  @override
  String get offersSaved => 'সংরক্ষিত হয়েছে।';

  @override
  String get hubOffers => 'আমি যা দিতে পারি';

  @override
  String get hubOffersSub => 'রেফারেল, মিটিং, মেন্টরিং';

  @override
  String get scamTitle => 'স্ক্যাম কীওয়ার্ড';

  @override
  String get scamHelp =>
      'যে শব্দ পোস্টের স্ক্যাম স্কোর বাড়ায়। প্রতিটি ছোট-বড় হাতের পার্থক্যহীন প্যাটার্ন। ওজন নির্দিষ্ট।';

  @override
  String get scamSignal => 'সংকেত';

  @override
  String get scamPattern => 'কীওয়ার্ড বা প্যাটার্ন';

  @override
  String get scamAdd => 'যোগ করুন';

  @override
  String get scamDelete => 'মুছুন';

  @override
  String get scamUpfrontFee => 'আগাম ফি';

  @override
  String get scamChatApp => 'শুধু চ্যাট অ্যাপ';

  @override
  String get scamSensitive => 'সংবেদনশীল তথ্য';

  @override
  String get scamPressure => 'তাড়াহুড়োর চাপ';

  @override
  String get scamTooGood => 'অবিশ্বাস্য রকম ভালো';

  @override
  String get scamErrPattern =>
      'প্যাটার্নটি সঠিক নয়। ২ থেকে ৩০০ অক্ষর এবং সঠিক রেগুলার এক্সপ্রেশন দিন।';

  @override
  String get hubScam => 'স্ক্যাম কীওয়ার্ড';

  @override
  String get notifTitle => 'নোটিফিকেশন';

  @override
  String get notifEmpty => 'এখনও কোনো নোটিফিকেশন নেই।';

  @override
  String get notifMarkAll => 'সব পঠিত করুন';

  @override
  String get evTitle => 'ইভেন্ট';

  @override
  String get evUpcoming => 'আসন্ন';

  @override
  String get evPast => 'অতীত';

  @override
  String get evEmpty => 'এখনও কোনো ইভেন্ট নেই।';

  @override
  String get evGoing => 'আমি যাচ্ছি';

  @override
  String get evNotGoing => 'আমার সিট বাতিল';

  @override
  String get evFull => 'পূর্ণ';

  @override
  String get evCancelled => 'বাতিল';

  @override
  String get evJoinLink => 'যোগদানের লিংক';

  @override
  String get evNew => 'নতুন ইভেন্ট';

  @override
  String get evCancelEvent => 'ইভেন্ট বাতিল';

  @override
  String get evFormTitle => 'নতুন ইভেন্ট';

  @override
  String get evFieldTitle => 'শিরোনাম';

  @override
  String get evFieldDescription => 'বিবরণ';

  @override
  String get evFieldVenue => 'স্থান';

  @override
  String get evFieldCity => 'শহর';

  @override
  String get evFieldUrl => 'অনলাইন লিংক (ঐচ্ছিক)';

  @override
  String get evFieldCapacity => 'ধারণক্ষমতা (ঐচ্ছিক)';

  @override
  String get evStarts => 'শুরু';

  @override
  String get evEnds => 'শেষ';

  @override
  String get evCreate => 'ইভেন্ট তৈরি করুন';

  @override
  String get evCreated => 'ইভেন্ট তৈরি হয়েছে।';

  @override
  String get evIssueTitle => 'শিরোনাম ৪ থেকে ২০০ অক্ষরের হতে হবে।';

  @override
  String get evIssueTime =>
      'ভবিষ্যতের একটি শুরুর সময় এবং তার পরের একটি শেষ সময় দিন।';

  @override
  String get evIssueCapacity => 'ধারণক্ষমতা ১ থেকে ১০০০০ এর মধ্যে হতে হবে।';

  @override
  String get evIssueLink => 'লিংক https:// দিয়ে শুরু হতে হবে';

  @override
  String get anTitle => 'ঘোষণা';

  @override
  String get anEmpty => 'এখন কোনো ঘোষণা নেই।';

  @override
  String get anPost => 'ঘোষণা দিন';

  @override
  String get anFieldTitle => 'শিরোনাম';

  @override
  String get anFieldBody => 'বার্তা';

  @override
  String get anPosted =>
      'প্রকাশিত হয়েছে। প্রতিটি সক্রিয় সদস্য নোটিফিকেশন পেয়েছেন।';

  @override
  String get anDelete => 'মুছুন';

  @override
  String get imTitle => 'প্রভাব ড্যাশবোর্ড';

  @override
  String get imHelp =>
      'শুধু মোট সংখ্যা, কোনো নাম নেই। স্টাফ যাচাই করার পরই প্লেসমেন্ট গণনা হয়।';

  @override
  String get imMembers => 'সক্রিয় সদস্য';

  @override
  String get imNew => 'নতুন সদস্য';

  @override
  String get imPlacements => 'যাচাই করা প্লেসমেন্ট';

  @override
  String get imOpps => 'খোলা সুযোগ';

  @override
  String get imReferrals => 'রেফারেল অনুরোধ';

  @override
  String get imQuestions => 'ফোরামের প্রশ্ন';

  @override
  String get imEvents => 'আসন্ন ইভেন্ট';

  @override
  String get imRsvps => 'ইভেন্টে নিবন্ধন';

  @override
  String get imByStatus => 'অবস্থা অনুযায়ী রেফারেল';

  @override
  String get imNoReferrals => 'এখনও কোনো রেফারেল অনুরোধ নেই।';

  @override
  String get hubEvents => 'ইভেন্ট';

  @override
  String get hubEventsSub => 'কমিউনিটির সাথে দেখা';

  @override
  String get hubAnnouncements => 'ঘোষণা';

  @override
  String get hubAnnouncementsSub => 'ওসিএসএআর থেকে খবর';

  @override
  String get hubImpact => 'প্রভাব ড্যাশবোর্ড';

  @override
  String get hubImpactSub => 'যাচাই করা ফলাফল ও কার্যক্রম';

  @override
  String evSpotsLeft(int n) {
    return 'আর $nটি সিট বাকি';
  }

  @override
  String evGoingCount(int n) {
    return '$n জন যাচ্ছেন';
  }

  @override
  String imDaysLabel(int n) {
    return 'শেষ $n দিন';
  }

  @override
  String get mtTitle => 'মিটিং';

  @override
  String get mtAsk => 'মিটিং চান';

  @override
  String get mtEmpty =>
      'এখনও কোনো মিটিং নেই। কোনো অ্যালামনাইকে মিটিংয়ের জন্য বলুন।';

  @override
  String get mtStatusRequested => 'সময়ের অপেক্ষায়';

  @override
  String get mtStatusScheduled => 'নির্ধারিত';

  @override
  String get mtStatusCompleted => 'সম্পন্ন';

  @override
  String get mtStatusCancelled => 'বাতিল';

  @override
  String get mtStatusDeclined => 'প্রত্যাখ্যাত';

  @override
  String get mtKindOfficeHour => 'অফিস আওয়ার';

  @override
  String get mtKindMock => 'মক ইন্টারভিউ';

  @override
  String get mtKindOther => 'অন্যান্য';

  @override
  String mtWith(String name) {
    return '$name এর সাথে';
  }

  @override
  String get mtOffers => 'প্রস্তাবিত সময়';

  @override
  String get mtNoOffers =>
      'এখনও কোনো সময় প্রস্তাব করা হয়নি। একটি প্রস্তাব দিন।';

  @override
  String get mtOfferedByYou => 'আপনি প্রস্তাব করেছেন';

  @override
  String get mtOfferedByThem => 'তারা প্রস্তাব করেছেন';

  @override
  String get mtAccept => 'গ্রহণ';

  @override
  String get mtDeclineOffer => 'প্রত্যাখ্যান';

  @override
  String get mtWithdraw => 'প্রত্যাহার';

  @override
  String get mtOfferTime => 'সময় প্রস্তাব করুন';

  @override
  String get mtDeclineRequest => 'অনুরোধ প্রত্যাখ্যান';

  @override
  String get mtCancel => 'মিটিং বাতিল';

  @override
  String get mtDone => 'সম্পন্ন করুন';

  @override
  String mtMinutes(int n) {
    return '$n মিনিট';
  }

  @override
  String get mtFormTitle => 'মিটিং চান';

  @override
  String get mtWho => 'কার কাছে চাইবেন?';

  @override
  String get mtNoCandidates =>
      'এখন কোনো অ্যালামনাই মিটিংয়ের জন্য প্রস্তুত নেই। পরে আবার দেখুন।';

  @override
  String get mtTopic => 'বিষয় কী?';

  @override
  String get mtMessage => 'বার্তা (ঐচ্ছিক)';

  @override
  String get mtTimes => 'আপনার সুবিধার সময় (ঐচ্ছিক, সর্বোচ্চ ৩টি)';

  @override
  String get mtAddTime => 'সময় যোগ করুন';

  @override
  String get mtSend => 'অনুরোধ পাঠান';

  @override
  String get mtSent => 'অনুরোধ পাঠানো হয়েছে। অ্যালামনাই একটি সময় জানাবেন।';

  @override
  String get mtPickDate => 'তারিখ ও সময় বাছুন';

  @override
  String get mtDuration => 'সময়কাল';

  @override
  String get mtTimeNote => 'নোট: লিংক বা স্থান (ঐচ্ছিক)';

  @override
  String get mtOfferSend => 'প্রস্তাব পাঠান';

  @override
  String get mtDialogCancel => 'বন্ধ করুন';

  @override
  String get mtIssueCandidate => 'কার কাছে চাইবেন তা বাছুন।';

  @override
  String get mtIssueTopic => 'বিষয় ৪ থেকে ২০০ অক্ষরের হতে হবে।';

  @override
  String get mtIssueMessage => 'বার্তা খুব বড় (সর্বোচ্চ ৫০০ অক্ষর)।';

  @override
  String get mtIssueTime =>
      'প্রতিটি সময় এখন থেকে ১৫ মিনিট থেকে ৬০ দিনের মধ্যে হতে হবে।';

  @override
  String get mtIssueTooMany => 'সর্বোচ্চ ৩টি সময় যোগ করা যায়।';

  @override
  String get mtErrTime =>
      'সময়টি সঠিক নয়। ১৫ মিনিট থেকে ৬০ দিনের মধ্যে একটি সময় বাছুন।';

  @override
  String get mtErrOverlap => 'আপনাদের একজনের ওই সময়ে আগে থেকেই মিটিং আছে।';

  @override
  String get hubMeetings => 'মিটিং';

  @override
  String get hubMeetingsSub => 'সময় চান বা প্রস্তাব করুন';

  @override
  String get mtReminderNote => 'মিটিংয়ের ১ ঘণ্টা আগে আপনি নোটিফিকেশন পাবেন।';

  @override
  String get mtSearch => 'নাম বা বিষয় দিয়ে অ্যালামনাই খুঁজুন';

  @override
  String get mtNoMatch => 'আপনার খোঁজের সাথে কোনো অ্যালামনাই মেলেনি।';

  @override
  String get bizTitle => 'সদস্যদের ব্যবসা';

  @override
  String get bizNotVerified =>
      'একজন সদস্য তালিকাভুক্ত করেছেন, OCSAR যাচাই করেনি';

  @override
  String get bizCategories => 'বিভাগ';

  @override
  String get bizAllListings => 'সব তালিকা';

  @override
  String get bizNewListings => 'নতুন তালিকা';

  @override
  String get bizEmpty => 'এখানে এখনও কোনো তালিকা নেই।';

  @override
  String get bizSearch => 'ব্যবসা খুঁজুন';

  @override
  String get bizCityFilter => 'শহর';

  @override
  String get bizAdd => 'আমার ব্যবসা যোগ করুন';

  @override
  String get bizMine => 'আমার ব্যবসা';

  @override
  String get bizMemberStudent => 'সদস্য: শিক্ষার্থী';

  @override
  String get bizMemberAlumnus => 'সদস্য: প্রাক্তন';

  @override
  String get bizLeaveTitle => 'আপনি অ্যাপ ছেড়ে যাচ্ছেন';

  @override
  String get bizLeaveBody =>
      'OCSAR এই ব্যবসা যাচাই করে না বা এর নিশ্চয়তা দেয় না।';

  @override
  String bizLeaveHost(String host) {
    return 'ওয়েবসাইট: $host';
  }

  @override
  String get bizOpen => 'খুলুন';

  @override
  String get bizCancel => 'বাতিল';

  @override
  String get bizDetails => 'বিস্তারিত';

  @override
  String get bizOpenLink => 'লিংক খুলুন';

  @override
  String get bizShare => 'শেয়ার';

  @override
  String get bizReport => 'রিপোর্ট';

  @override
  String get bizContact => 'যোগাযোগ';

  @override
  String bizShareText(String name, String link) {
    return 'BRACU প্ল্যাটফর্মে $name: $link';
  }

  @override
  String get bizPostTitle => 'আপনার ব্যবসা যোগ করুন';

  @override
  String get bizEditTitle => 'তালিকা সম্পাদনা';

  @override
  String get bizFName => 'ব্যবসার নাম';

  @override
  String get bizFCategory => 'বিভাগ';

  @override
  String get bizFShort => 'সংক্ষিপ্ত বর্ণনা';

  @override
  String get bizFDetails => 'বিস্তারিত (ঐচ্ছিক)';

  @override
  String get bizFLink => 'আপনার ওয়েবসাইট বা পেজের লিংক';

  @override
  String get bizFCity => 'শহর (ঐচ্ছিক)';

  @override
  String get bizFEmail => 'যোগাযোগের ইমেইল (ঐচ্ছিক)';

  @override
  String get bizFPhone => 'যোগাযোগের ফোন (ঐচ্ছিক)';

  @override
  String get bizFShowContact => 'সদস্যদের আমার যোগাযোগের তথ্য দেখান';

  @override
  String get bizFLogo => 'লোগো (PNG বা JPG, সর্বোচ্চ ২ MB)';

  @override
  String get bizFLogoPick => 'লোগো বাছুন';

  @override
  String get bizFLogoRemove => 'লোগো সরান';

  @override
  String get bizFPreview => 'প্রিভিউ';

  @override
  String get bizFReviewNote => 'তালিকা দেখানোর আগে স্টাফ পর্যালোচনা করবেন।';

  @override
  String get bizFSubmit => 'পর্যালোচনার জন্য পাঠান';

  @override
  String get bizFSaved => 'পাঠানো হয়েছে। দেখানোর আগে স্টাফ পর্যালোচনা করবেন।';

  @override
  String get bizStatusPending => 'পর্যালোচনার অপেক্ষায়';

  @override
  String get bizStatusApproved => 'দৃশ্যমান';

  @override
  String get bizStatusRejected => 'অনুমোদিত হয়নি';

  @override
  String get bizStatusFlagged => 'পর্যালোচনায় (রিপোর্ট হয়েছে)';

  @override
  String get bizStatusHidden => 'লুকানো';

  @override
  String bizRejectedWhy(String reason) {
    return 'কারণ: $reason';
  }

  @override
  String get bizEdit => 'সম্পাদনা';

  @override
  String get bizHide => 'লুকান';

  @override
  String get bizUnhide => 'দেখান';

  @override
  String get bizDelete => 'মুছুন';

  @override
  String get bizDeleteConfirm => 'এই তালিকা মুছবেন?';

  @override
  String bizVisits(int n) {
    return '$n বার দেখা';
  }

  @override
  String get bizMineEmpty => 'আপনার এখনও কোনো তালিকা নেই।';

  @override
  String get bizReportTitle => 'এই তালিকা রিপোর্ট করুন';

  @override
  String get bizReasonScam => 'প্রতারণা';

  @override
  String get bizReasonOffensive => 'আপত্তিকর';

  @override
  String get bizReasonWrongLink => 'ভুল বা নষ্ট লিংক';

  @override
  String get bizReasonNotBusiness => 'ব্যবসা নয়';

  @override
  String get bizReasonOther => 'অন্যান্য';

  @override
  String get bizReportDetail => 'বিস্তারিত (ঐচ্ছিক)';

  @override
  String get bizReportSend => 'রিপোর্ট পাঠান';

  @override
  String get bizReportSent => 'ধন্যবাদ। স্টাফ দেখবেন।';

  @override
  String get bizModTitle => 'তালিকা পর্যালোচনা';

  @override
  String get bizModEmpty => 'পর্যালোচনার কিছু নেই।';

  @override
  String get bizApprove => 'অনুমোদন';

  @override
  String get bizReject => 'প্রত্যাখ্যান';

  @override
  String get bizHold => 'স্থগিত';

  @override
  String get bizCheckLink => 'লিংক দেখুন';

  @override
  String get bizRejectReason => 'কারণ (মালিককে দেখানো হবে)';

  @override
  String bizOwnerBy(String name) {
    return '$name এর';
  }

  @override
  String bizReportCount(int n) {
    return '$nটি রিপোর্ট';
  }

  @override
  String get bizFlagged => 'রিপোর্ট হয়েছে';

  @override
  String get bizCatTitle => 'ব্যবসার বিভাগ';

  @override
  String get bizCatAdd => 'বিভাগ যোগ করুন';

  @override
  String get bizCatName => 'বিভাগের নাম';

  @override
  String get bizCatRename => 'নাম বদলান';

  @override
  String get bizCatDisable => 'বন্ধ করুন';

  @override
  String get bizCatEnable => 'চালু করুন';

  @override
  String get bizCatDelete => 'মুছুন';

  @override
  String get bizCatUp => 'উপরে নিন';

  @override
  String get bizCatDown => 'নিচে নিন';

  @override
  String get bizCatDisabled => 'বন্ধ';

  @override
  String get bizIssueCategory => 'একটি বিভাগ বাছুন।';

  @override
  String get bizIssueName => 'নাম ২ থেকে ১২০ অক্ষরের হতে হবে।';

  @override
  String get bizIssueShort => 'সংক্ষিপ্ত বর্ণনা ১০ থেকে ২৮০ অক্ষরের হতে হবে।';

  @override
  String get bizIssueDetails => 'বিস্তারিত খুব বড় (সর্বোচ্চ ২০০০ অক্ষর)।';

  @override
  String get bizIssueLink =>
      'লিংক https:// দিয়ে শুরু হতে হবে এবং কোনো ওয়েবসাইট বা পেজের আসল ঠিকানা হতে হবে (ছোট লিংক বা IP ঠিকানা নয়)।';

  @override
  String get bizIssueCity => 'শহরের নাম খুব বড়।';

  @override
  String get bizIssueEmail => 'ইমেইলটি ঠিক মনে হচ্ছে না।';

  @override
  String get bizIssuePhone => 'ফোন নম্বরটি ঠিক মনে হচ্ছে না।';

  @override
  String get bizIssueContact => 'দেখানোর জন্য একটি ইমেইল বা ফোন নম্বর দিন।';

  @override
  String get bizErrNotAllowed => 'আপনি এটি করতে পারবেন না।';

  @override
  String get bizErrNotFound => 'এই তালিকা আর নেই।';

  @override
  String get bizErrLimit => 'সীমা পূর্ণ: ৩টি তালিকা, আর দিনে ৫টি নতুন।';

  @override
  String get bizErrNetwork => 'সংযোগ নেই। আবার চেষ্টা করুন।';

  @override
  String get bizErrUnknown => 'কিছু একটা ভুল হয়েছে।';

  @override
  String get bizErrLogo => 'লোগো PNG বা JPG হতে হবে, সর্বোচ্চ ২ MB।';

  @override
  String get bizErrDuplicate => 'আপনি এই তালিকা আগেই রিপোর্ট করেছেন।';

  @override
  String get bizErrInUse => 'যে বিভাগে তালিকা আছে তা শুধু বন্ধ করা যায়।';

  @override
  String get bizErrReason => 'একটি কারণ লিখুন (কমপক্ষে ৩ অক্ষর)।';

  @override
  String get bizErrInvalid => 'ফর্মটি দেখে নিন।';

  @override
  String get hubBusiness => 'ব্যবসা';

  @override
  String get hubBusinessSub => 'সদস্যদের চালানো ব্যবসা';

  @override
  String get hubBizReview => 'ব্যবসার তালিকা পর্যালোচনা';

  @override
  String get hubBizCats => 'ব্যবসার বিভাগ';

  @override
  String get bizClose => 'বন্ধ করুন';

  @override
  String get bizMore => 'আরও দেখুন';

  @override
  String get hubClasses => 'ক্লাস';

  @override
  String get hubClassesSub => 'ক্লাসে যোগ দিন বা ক্লাস পরিচালনা করুন';

  @override
  String get hubTeacherReview => 'শিক্ষকের অনুরোধ দেখুন';

  @override
  String get clsTitle => 'ক্লাস';

  @override
  String get clsJoin => 'ক্লাসে যোগ দিন';

  @override
  String get clsTeaching => 'যে ক্লাস পড়াচ্ছি';

  @override
  String get clsEnrolled => 'যে ক্লাসে আছি';

  @override
  String get clsCreate => 'ক্লাস তৈরি করুন';

  @override
  String get clsEmptyEnrolled => 'আপনি এখনো কোনো ক্লাসে যোগ দেননি।';

  @override
  String get clsEmptyEnrolledMsg => 'শিক্ষকের কাছ থেকে ৮ অক্ষরের কোডটি নিন।';

  @override
  String get clsEmptyTeaching => 'আপনি কোনো ক্লাস পড়াচ্ছেন না।';

  @override
  String get clsCodeHint => '৮ অক্ষরের কোড';

  @override
  String get clsJoinBtn => 'যোগ দিন';

  @override
  String get clsJoined => 'আপনি ক্লাসে যোগ দিয়েছেন।';

  @override
  String get clsErrInvalidCode => 'কোডটি কাজ করেনি। আবার দেখে চেষ্টা করুন।';

  @override
  String get clsErrTooMany =>
      'অনেকবার ভুল কোড দিয়েছেন। এক ঘণ্টা পরে আবার চেষ্টা করুন।';

  @override
  String get clsErrNotAllowed => 'আপনার এটি করার অনুমতি নেই।';

  @override
  String get clsErrNotFound => 'ক্লাসটি পাওয়া যায়নি।';

  @override
  String get clsErrArchived => 'ক্লাসটি আর্কাইভ করা, শুধু পড়া যাবে।';

  @override
  String get clsErrNetwork => 'সংযোগ নেই। আবার চেষ্টা করুন।';

  @override
  String get clsErrUnknown => 'কিছু একটা ভুল হয়েছে।';

  @override
  String get clsErrInvalid => 'যা লিখেছেন তা আবার দেখুন।';

  @override
  String get clsErrLink => 'https:// দিয়ে শুরু হওয়া লিংক দিন।';

  @override
  String get clsErrFile =>
      'ফাইলটি এখনো ব্যবহার করা যাবে না। আগে স্ক্যান শেষ হতে হবে।';

  @override
  String get clsErrAlreadyRequested =>
      'আপনার একটি অনুরোধ আগে থেকেই অপেক্ষায় আছে।';

  @override
  String get clsErrReason => 'কমপক্ষে ৩ অক্ষরের একটি কারণ লিখুন।';

  @override
  String get clsCourseCode => 'কোর্স কোড (যেমন CSE111)';

  @override
  String get clsCourseTitle => 'কোর্সের নাম';

  @override
  String get clsSection => 'সেকশন';

  @override
  String get clsTerm => 'সেমিস্টার (যেমন Spring 2027)';

  @override
  String get clsTabAnnouncements => 'ঘোষণা';

  @override
  String get clsTabMaterials => 'উপকরণ';

  @override
  String get clsTabPeople => 'সদস্য';

  @override
  String get clsNoAnnouncements => 'এখনো কোনো ঘোষণা নেই।';

  @override
  String get clsNoMaterials => 'এখনো কোনো উপকরণ নেই।';

  @override
  String get clsPost => 'পোস্ট করুন';

  @override
  String get clsNewAnnouncement => 'নতুন ঘোষণা';

  @override
  String get clsAnnTitle => 'শিরোনাম';

  @override
  String get clsAnnBody => 'বার্তা';

  @override
  String get clsPinned => 'উপরে রাখুন';

  @override
  String get clsAddMaterial => 'উপকরণ যোগ করুন';

  @override
  String get clsMatTitle => 'শিরোনাম';

  @override
  String get clsMatKindFile => 'ফাইল';

  @override
  String get clsMatKindLink => 'লিংক';

  @override
  String get clsMatKindText => 'লেখা';

  @override
  String get clsMatLink => 'লিংক (https)';

  @override
  String get clsMatText => 'লেখা';

  @override
  String get clsMatTopic => 'বিষয় (ঐচ্ছিক)';

  @override
  String get clsMatPublish => 'এখনই প্রকাশ করুন';

  @override
  String get clsPickFile => 'ফাইল বাছুন';

  @override
  String get clsPublish => 'প্রকাশ করুন';

  @override
  String get clsUnpublish => 'লুকান';

  @override
  String get clsDraft => 'খসড়া';

  @override
  String get clsOpen => 'খুলুন';

  @override
  String get clsDelete => 'মুছুন';

  @override
  String clsJoinCodeLabel(String code) {
    return 'যোগ দেওয়ার কোড: $code';
  }

  @override
  String get clsJoinOn => 'কোড দিয়ে শিক্ষার্থীরা যোগ দিতে পারবে';

  @override
  String get clsResetCode => 'নতুন কোড';

  @override
  String get clsArchive => 'ক্লাস আর্কাইভ করুন';

  @override
  String get clsArchiveBody => 'আর্কাইভ করা ক্লাস শুধু পড়া যাবে।';

  @override
  String get clsLeave => 'ক্লাস ছাড়ুন';

  @override
  String get clsLeaveBody => 'কোড দিয়ে আবার যোগ দিতে পারবেন।';

  @override
  String get clsRemove => 'সরান';

  @override
  String clsRemoveBody(String name) {
    return '$name-কে ক্লাস থেকে সরাবেন?';
  }

  @override
  String get clsRoleTeacher => 'শিক্ষক';

  @override
  String get clsRoleTa => 'সহকারী';

  @override
  String get clsRoleStudent => 'শিক্ষার্থী';

  @override
  String get clsArchivedBanner => 'আর্কাইভ করা: শুধু পড়া যাবে';

  @override
  String clsUnread(int n) {
    return '$nটি নতুন';
  }

  @override
  String clsTeacherLine(String name) {
    return 'শিক্ষক: $name';
  }

  @override
  String get clsRequestTeacher => 'শিক্ষক হওয়ার অনুরোধ';

  @override
  String get clsRequestBody =>
      'প্রতিটি শিক্ষককে স্টাফ অনুমোদন দেন। নিজের সম্পর্কে একটু লিখুন।';

  @override
  String get clsRequestNote => 'নোট (ঐচ্ছিক)';

  @override
  String get clsRequestSend => 'অনুরোধ পাঠান';

  @override
  String get clsRequestPending => 'আপনার অনুরোধ স্টাফের অপেক্ষায় আছে।';

  @override
  String get clsRequestApproved => 'অনুমোদিত। আপনি ক্লাস তৈরি করতে পারবেন।';

  @override
  String clsRequestRejected(String reason) {
    return 'অনুমোদিত হয়নি: $reason';
  }

  @override
  String get clsStaffTitle => 'শিক্ষকের অনুরোধ';

  @override
  String get clsApprove => 'অনুমোদন';

  @override
  String get clsReject => 'বাতিল';

  @override
  String get clsRejectReason => 'কারণ';

  @override
  String get clsNoRequests => 'কোনো অনুরোধ অপেক্ষায় নেই।';

  @override
  String get clsCancel => 'বাতিল করুন';

  @override
  String get clsYes => 'হ্যাঁ';

  @override
  String get clsClose => 'বন্ধ করুন';

  @override
  String get clsTabAssignments => 'অ্যাসাইনমেন্ট';

  @override
  String get clsTabExams => 'পরীক্ষা';

  @override
  String get asgNew => 'নতুন অ্যাসাইনমেন্ট';

  @override
  String get asgEdit => 'অ্যাসাইনমেন্ট সম্পাদনা';

  @override
  String get asgEmpty => 'এখনো কোনো অ্যাসাইনমেন্ট নেই।';

  @override
  String get asgDraftTag => 'খসড়া';

  @override
  String get asgClosedTag => 'বন্ধ';

  @override
  String asgDue(String when) {
    return 'জমার সময় $when';
  }

  @override
  String asgPointsOf(String n) {
    return '$n পয়েন্ট';
  }

  @override
  String get asgInstructions => 'নির্দেশনা';

  @override
  String get asgRubric => 'রুব্রিক';

  @override
  String get asgAddRubric => 'রুব্রিক লাইন যোগ করুন';

  @override
  String get asgRubricLabel => 'লাইন';

  @override
  String get asgRubricPoints => 'পয়েন্ট';

  @override
  String asgRubricTotal(String t, String m) {
    return 'রুব্রিকের যোগফল $t / $m';
  }

  @override
  String get asgFieldTitle => 'শিরোনাম';

  @override
  String get asgFieldInstr => 'নির্দেশনা';

  @override
  String get asgFieldMax => 'সর্বোচ্চ পয়েন্ট';

  @override
  String get asgFieldDue => 'জমার তারিখ ও সময়';

  @override
  String get asgPickDate => 'তারিখ ও সময় বাছুন';

  @override
  String get asgAllowLate => 'দেরিতে জমা নিন';

  @override
  String get asgPenalty => 'দেরির জরিমানা (শতাংশ)';

  @override
  String get asgResubmit => 'আবার জমা দেওয়ার সুযোগ';

  @override
  String get asgKindText => 'লেখা উত্তর';

  @override
  String get asgKindFile => 'ফাইল আপলোড';

  @override
  String get asgKindBoth => 'লেখা বা ফাইল';

  @override
  String get asgSave => 'সংরক্ষণ';

  @override
  String get asgPublish => 'প্রকাশ করুন';

  @override
  String get asgClose => 'বন্ধ করুন';

  @override
  String get asgDelete => 'মুছুন';

  @override
  String get asgSubmit => 'জমা দিন';

  @override
  String get asgYourAnswer => 'আপনার উত্তর';

  @override
  String get asgAddFile => 'ফাইল যোগ করুন';

  @override
  String get asgFilesHint =>
      'সর্বোচ্চ ৫টি ফাইল (PDF, DOCX, ছবি, zip), প্রতিটি ২০ এমবি';

  @override
  String asgReceipt(String time, int v) {
    return 'জমা হয়েছে $time, সংস্করণ $v';
  }

  @override
  String asgReceiptLate(String time, int v) {
    return 'দেরিতে জমা হয়েছে $time, সংস্করণ $v';
  }

  @override
  String asgTimeLeft(String t) {
    return 'বাকি সময়: $t';
  }

  @override
  String get asgPastDue => 'সময় শেষ হয়ে গেছে';

  @override
  String get asgClosedMsg => 'এই অ্যাসাইনমেন্ট বন্ধ।';

  @override
  String get asgGradeHidden =>
      'শিক্ষক প্রকাশ করলে আপনার গ্রেড এখানে দেখা যাবে।';

  @override
  String asgGradeLine(String points, String max) {
    return 'গ্রেড: $points / $max';
  }

  @override
  String get asgFeedback => 'মন্তব্য';

  @override
  String asgReturned(String note) {
    return 'শিক্ষক আবার জমা দিতে বলেছেন: $note';
  }

  @override
  String get asgGradingTitle => 'গ্রেডিং';

  @override
  String get asgNoSubmission => 'জমা দেননি';

  @override
  String get asgPointsField => 'পয়েন্ট';

  @override
  String get asgSaveGrade => 'গ্রেড সংরক্ষণ';

  @override
  String get asgApplyPenalty => 'দেরির জরিমানা প্রয়োগ করুন';

  @override
  String get asgReturn => 'আবার জমা দিতে বলুন';

  @override
  String get asgPublishGrades => 'সব গ্রেড প্রকাশ করুন';

  @override
  String asgPublishedCount(int n) {
    return 'প্রকাশিত গ্রেড: $n';
  }

  @override
  String get asgPrev => 'আগের';

  @override
  String get asgNext => 'পরের';

  @override
  String get asgSaved => 'সংরক্ষিত';

  @override
  String get asgStatusMissing => 'জমা নেই';

  @override
  String get asgStatusSubmitted => 'জমা হয়েছে';

  @override
  String get asgStatusLate => 'দেরিতে';

  @override
  String get asgStatusReturned => 'ফেরত';

  @override
  String get asgGraded => 'গ্রেড দেওয়া হয়েছে';

  @override
  String get asgScanPending => 'ফাইল স্ক্যানের অপেক্ষায়';

  @override
  String get asgErrClosed => 'এই অ্যাসাইনমেন্ট বন্ধ।';

  @override
  String get asgErrLate => 'সময় শেষ, দেরিতে জমা নেওয়া হচ্ছে না।';

  @override
  String get asgErrFile =>
      'একটি ফাইল নেওয়া যায়নি। PDF, DOCX, ছবি বা zip, ২০ এমবির মধ্যে দিন।';

  @override
  String get asgErrAlready => 'আপনি আগেই জমা দিয়েছেন।';

  @override
  String get asgErrSubmission =>
      'অ্যাসাইনমেন্টের চাহিদা অনুযায়ী উত্তর বা ফাইল দিন।';

  @override
  String get asgErrPoints =>
      'পয়েন্ট ০ থেকে সর্বোচ্চ সীমার মধ্যে একটি সংখ্যা হতে হবে।';

  @override
  String get asgErrRubric => 'রুব্রিকের যোগফল সর্বোচ্চ পয়েন্টের সমান হতে হবে।';

  @override
  String get asgErrDue => 'ভবিষ্যতের একটি জমার তারিখ দিন।';

  @override
  String get asgErrTitle => 'একটি শিরোনাম দিন।';

  @override
  String get asgErrMax => 'সর্বোচ্চ পয়েন্ট ০-এর বেশি হতে হবে।';

  @override
  String get asgErrDate => 'ভবিষ্যতের একটি তারিখ দিন।';

  @override
  String get asgErrDuration => 'সময়কাল ৫ থেকে ৬০০ মিনিট হতে হবে।';

  @override
  String get asgErrGeneric => 'যা লিখেছেন তা আবার দেখুন।';

  @override
  String get examNew => 'নতুন পরীক্ষা';

  @override
  String get examEdit => 'পরীক্ষা সম্পাদনা';

  @override
  String get examEmpty => 'এখনো কোনো পরীক্ষা নেই।';

  @override
  String get examKindMidterm => 'মিডটার্ম';

  @override
  String get examKindFinal => 'ফাইনাল';

  @override
  String get examKindQuiz => 'কুইজ';

  @override
  String get examKindViva => 'ভাইভা';

  @override
  String get examRoom => 'কক্ষ';

  @override
  String get examDuration => 'সময়কাল (মিনিট)';

  @override
  String get examWhen => 'তারিখ ও সময়';

  @override
  String get examScores => 'স্কোর দিন';

  @override
  String get examPublish => 'স্কোর প্রকাশ করুন';

  @override
  String get examScoresPublished => 'স্কোর প্রকাশিত';

  @override
  String examScoreOf(String max) {
    return 'স্কোর (সর্বোচ্চ $max)';
  }

  @override
  String get gbTitle => 'গ্রেডবুক';

  @override
  String get gbExport => 'CSV এক্সপোর্ট';

  @override
  String gbClassAverage(String avg) {
    return 'ক্লাসের গড় $avg';
  }

  @override
  String get gbNoGrade => 'এখনো প্রকাশিত হয়নি';

  @override
  String get gbStudent => 'শিক্ষার্থী';

  @override
  String get upTitle => 'আসন্ন';

  @override
  String get upEmpty => 'আগামী ৩০ দিনে কিছু নেই।';

  @override
  String get upDone => 'জমা হয়েছে';

  @override
  String get upExam => 'পরীক্ষা';

  @override
  String get upAssignment => 'অ্যাসাইনমেন্ট';

  @override
  String get hubUpcoming => 'আসন্ন কাজ';

  @override
  String get hubUpcomingSub => 'জমার সময় ও পরীক্ষা';

  @override
  String get clsLessons => 'পাঠ';

  @override
  String get clsQuizzes => 'কুইজ';

  @override
  String get clsQuestionBank => 'প্রশ্নভান্ডার';

  @override
  String get lzTitle => 'পাঠ';

  @override
  String get lzEmpty => 'এখনও কোনো পাঠ নেই।';

  @override
  String get lzAddModule => 'মডিউল যোগ করুন';

  @override
  String get lzModuleName => 'মডিউলের নাম';

  @override
  String get lzAddLesson => 'পাঠ যোগ করুন';

  @override
  String get lzLessonTitle => 'পাঠের শিরোনাম';

  @override
  String get lzKindText => 'লেখা';

  @override
  String get lzKindLink => 'লিংক';

  @override
  String get lzBody => 'পাঠের লেখা';

  @override
  String get lzUrl => 'লিংক (https://...)';

  @override
  String get lzPublish => 'প্রকাশ করুন';

  @override
  String get lzUnpublish => 'লুকান';

  @override
  String get lzDraft => 'খসড়া';

  @override
  String get lzMarkDone => 'শেষ হয়েছে চিহ্নিত করুন';

  @override
  String get lzOpenLink => 'লিংক খুলুন';

  @override
  String get lzDeleteModule => 'মডিউল মুছুন';

  @override
  String lzProgress(String done, String total) {
    return '$totalটির মধ্যে $doneটি পাঠ শেষ';
  }

  @override
  String qzProgress(String done, String total) {
    return '$totalটির মধ্যে $doneটি কুইজ শেষ';
  }

  @override
  String get qzTitle => 'কুইজ';

  @override
  String get qzEmpty => 'এখনও কোনো কুইজ নেই।';

  @override
  String get qzNew => 'নতুন কুইজ';

  @override
  String get qzFieldTitle => 'শিরোনাম';

  @override
  String get qzFieldInstr => 'নির্দেশনা';

  @override
  String get qzDuration => 'কত মিনিট সময়';

  @override
  String get qzOpens => 'শুরু';

  @override
  String get qzCloses => 'শেষ';

  @override
  String get qzAttemptsField => 'কতবার দেওয়া যাবে';

  @override
  String get qzShowAnswers => 'কুইজ শেষ হলে সঠিক উত্তর দেখান';

  @override
  String get qzPick => 'এই কুইজের প্রশ্ন';

  @override
  String get qzPointsEach => 'নম্বর';

  @override
  String get qzSaveDraft => 'খসড়া হিসেবে রাখুন';

  @override
  String get qzSavePublish => 'রেখে প্রকাশ করুন';

  @override
  String get qzPublish => 'কুইজ প্রকাশ করুন';

  @override
  String get qzClose => 'কুইজ বন্ধ করুন';

  @override
  String get qzDelete => 'কুইজ মুছুন';

  @override
  String get qzStatusDraft => 'খসড়া';

  @override
  String get qzStatusPublished => 'চালু';

  @override
  String get qzStatusClosed => 'বন্ধ';

  @override
  String get qzStart => 'কুইজ শুরু করুন';

  @override
  String get qzResume => 'চলমান চেষ্টা চালিয়ে যান';

  @override
  String get qzNotOpenYet => 'এখন চালু নেই';

  @override
  String qzOpensAt(String when) {
    return 'শুরু $when';
  }

  @override
  String qzClosesAt(String when) {
    return 'শেষ $when';
  }

  @override
  String qzMinutes(String n) {
    return '$n মিনিট';
  }

  @override
  String qzAttemptLine(String n) {
    return 'চেষ্টা $n';
  }

  @override
  String qzScore(String a, String b) {
    return '$a / $b';
  }

  @override
  String get qzPending => 'শিক্ষকের জন্য অপেক্ষা';

  @override
  String get qzInProgress => 'চলছে';

  @override
  String get qzReview => 'দেখুন';

  @override
  String qzTimeLeft(String t) {
    return 'সময় বাকি: $t';
  }

  @override
  String get qzSubmit => 'কুইজ জমা দিন';

  @override
  String get qzSubmitConfirm => 'এখন জমা দেবেন? পরে উত্তর বদলানো যাবে না।';

  @override
  String get qzSubmitted => 'জমা হয়েছে';

  @override
  String get qzSaveFailed => 'শেষ উত্তরটি সংরক্ষণ করা যায়নি। সংযোগ দেখুন।';

  @override
  String get qzTimeUp => 'সময় শেষ। সংরক্ষিত উত্তর জমা হয়েছে।';

  @override
  String get qzResultHidden => 'শিক্ষক প্রকাশ করলে আপনার ফল দেখা যাবে।';

  @override
  String get qzTrue => 'সত্য';

  @override
  String get qzFalse => 'মিথ্যা';

  @override
  String get qzYourAnswer => 'আপনার উত্তর';

  @override
  String get qzCorrectAnswer => 'সঠিক উত্তর';

  @override
  String get qzNeedsGrading => 'নম্বর দিতে হবে';

  @override
  String get qzSavePoints => 'নম্বর রাখুন';

  @override
  String get qzPoints => 'নম্বর';

  @override
  String get qzFeedback => 'মন্তব্য';

  @override
  String get qzPublishResults => 'ফল প্রকাশ করুন';

  @override
  String qzPublishedN(String n) {
    return '$n জন শিক্ষার্থীর ফল প্রকাশ হয়েছে';
  }

  @override
  String get qzAttemptsList => 'চেষ্টাসমূহ';

  @override
  String get qzNoAttempts => 'এখনও কেউ চেষ্টা করেনি।';

  @override
  String get qzBankEmpty => 'এখনও কোনো প্রশ্ন নেই।';

  @override
  String get qzAddQuestion => 'প্রশ্ন যোগ করুন';

  @override
  String get qzQKind => 'ধরন';

  @override
  String get qzKindMcq => 'বহুনির্বাচনী';

  @override
  String get qzKindTf => 'সত্য বা মিথ্যা';

  @override
  String get qzKindShort => 'সংক্ষিপ্ত উত্তর';

  @override
  String get qzPrompt => 'প্রশ্ন';

  @override
  String qzOption(String n) {
    return 'বিকল্প $n';
  }

  @override
  String get qzAddOption => 'বিকল্প যোগ করুন';

  @override
  String get qzModelAnswer => 'আদর্শ উত্তর (শুধু আপনি দেখবেন)';

  @override
  String get qzExplanation => 'ব্যাখ্যা (অনুমতি থাকলে কুইজের পরে দেখাবে)';

  @override
  String get qzErrNotOpen => 'এই কুইজ এখন চালু নেই।';

  @override
  String get qzErrAttempts => 'আপনার সব চেষ্টা শেষ।';

  @override
  String get qzErrInUse =>
      'শিক্ষার্থীরা উত্তর দিয়ে ফেলেছে, তাই বদলানো যাবে না।';

  @override
  String get qzErrNotPublished => 'ফল এখনও প্রকাশ হয়নি।';

  @override
  String get qzErrOptions => '২ থেকে ৬টি বিকল্প দিন, কোনোটি ফাঁকা নয়।';

  @override
  String get qzErrCorrect => 'সঠিক উত্তর বেছে নিন।';

  @override
  String get qzErrPrompt => 'প্রশ্নটি লিখুন।';

  @override
  String get qzErrWindow => 'শেষের সময় শুরুর পরে এবং ভবিষ্যতে হতে হবে।';

  @override
  String get qzErrItems => 'অন্তত একটি প্রশ্ন বেছে প্রতিটির নম্বর দিন।';

  @override
  String get qzErrLink => 'লিংক https:// দিয়ে শুরু হতে হবে।';

  @override
  String get upQuiz => 'কুইজ';

  @override
  String get clsAiHelp => 'এআই সহায়তা';

  @override
  String get clsStudy => 'পড়ার সহায়ক';

  @override
  String get consentAiGradingTitle => 'শিক্ষকদের জন্য এআই খসড়া';

  @override
  String get consentAiGradingDesc =>
      'এআই মডেল শিক্ষার্থীদের উত্তর (নাম ছাড়া) পড়ে নম্বর ও কুইজ প্রশ্নের খসড়া দেবে। সিদ্ধান্ত সবসময় আপনার।';

  @override
  String get aiTitle => 'এই ক্লাসের এআই সহায়তা';

  @override
  String get aiIntro =>
      'তিনটিই বন্ধ থাকে, আপনি চালু না করা পর্যন্ত। এআই শুধু খসড়া লেখে। প্রতিটি আপনি নেবেন বা বাদ দেবেন।';

  @override
  String get aiGrading => 'নম্বরের খসড়া';

  @override
  String get aiGradingDesc =>
      'লেখা উত্তরের জন্য নম্বর ও মন্তব্য সুপারিশ করে। নাম কখনো পাঠানো হয় না।';

  @override
  String get aiQuizOpt => 'প্রশ্নের খসড়া';

  @override
  String get aiQuizDesc =>
      'কুইজের প্রশ্ন খসড়া করে। আপনি অনুমোদন না দিলে কিছু যোগ হয় না।';

  @override
  String get aiStudyOpt => 'শিক্ষার্থীদের পড়ার সহায়ক';

  @override
  String get aiStudyDesc =>
      'শিক্ষার্থীরা এই ক্লাসের প্রকাশিত নোট ও পাঠ নিয়ে প্রশ্ন করতে পারবে।';

  @override
  String get aiNeedConsent =>
      'আগে \"শিক্ষকদের জন্য এআই খসড়া\" সম্মতি দিতে হবে।';

  @override
  String get aiOpenPrivacy => 'গোপনীয়তা সেটিংস খুলুন';

  @override
  String aiUsageLine(String kind, String used, String limit) {
    return '$kind: আজ $limit-এর মধ্যে $used ব্যবহার হয়েছে';
  }

  @override
  String get aiKindGrade => 'নম্বরের খসড়া';

  @override
  String get aiKindQuiz => 'প্রশ্নের খসড়া';

  @override
  String get aiKindStudy => 'পড়ার প্রশ্ন';

  @override
  String get aiDraftBanner => 'এআই খসড়া। এটি শুধু সুপারিশ। সিদ্ধান্ত আপনার।';

  @override
  String get aiRequestDraft => 'এআইয়ের কাছে খসড়া চান';

  @override
  String get aiWaiting => 'এআই কাজ করছে। এক মিনিট লাগতে পারে।';

  @override
  String get aiRefresh => 'আবার দেখুন';

  @override
  String get aiAccept => 'এই নম্বর নিন';

  @override
  String get aiReject => 'খসড়া বাদ দিন';

  @override
  String get aiFailed => 'এআই খসড়া করতে পারেনি। নিজে নম্বর দিন।';

  @override
  String get aiFlagInjection =>
      'এই উত্তরে এআইকে নির্দেশ দেওয়ার চেষ্টা আছে। মনোযোগ দিয়ে পড়ুন।';

  @override
  String get aiFlagClamped => 'এআইয়ের নম্বর সীমার বাইরে ছিল, ঠিক করা হয়েছে।';

  @override
  String get aiAcceptedNote =>
      'প্রকাশিত নয় এমন নম্বর হিসেবে রাখা হয়েছে। আপনি প্রকাশ করলেই শিক্ষার্থীরা দেখবে।';

  @override
  String get aiDraftWithAi => 'এআই দিয়ে খসড়া করুন';

  @override
  String get aiTopic => 'বিষয়';

  @override
  String get aiCount => 'কয়টি প্রশ্ন (১ থেকে ১০)';

  @override
  String get aiKindMixed => 'মিশ্র';

  @override
  String get aiRequest => 'চান';

  @override
  String get aiQuizDraftTitle => 'প্রশ্নের খসড়া';

  @override
  String get aiApprove => 'প্রশ্নভান্ডারে যোগ করুন';

  @override
  String get aiApproved => 'যোগ হয়েছে';

  @override
  String get aiDiscardAll => 'সব বাদ দিন';

  @override
  String get aiDraftsNote =>
      'আপনি অনুমোদন না দিলে কিছু যোগ হয় না। প্রতিটি উত্তর নিজে যাচাই করুন।';

  @override
  String get aiStudyTitle => 'পড়ার সহায়ক';

  @override
  String get aiStudyNote =>
      'উত্তর শুধু এই ক্লাসের নোট ও পাঠ থেকে আসে। ভুল হতে পারে। শিক্ষকের সাথে যাচাই করুন।';

  @override
  String get aiStudyOff => 'শিক্ষক এই ক্লাসে এটি চালু করেননি।';

  @override
  String get aiYourQuestion => 'আপনার প্রশ্ন';

  @override
  String get aiAsk => 'প্রশ্ন করুন';

  @override
  String get aiSources => 'উৎস';

  @override
  String get aiNoAsks => 'এখনও কোনো প্রশ্ন নেই।';

  @override
  String get aiErrDisabled => 'এই ক্লাসে এআই সহায়তা বন্ধ আছে।';

  @override
  String get aiErrConsent => 'আগে গোপনীয়তা সেটিংসে আপনার সম্মতি দিতে হবে।';

  @override
  String get aiErrLimit => 'আজকের সীমা শেষ। আগামীকাল চেষ্টা করুন।';

  @override
  String get aiErrAlready => 'এর জন্য ইতিমধ্যে একটি খসড়া অপেক্ষায় আছে।';

  @override
  String get aiErrTopic => '৩ থেকে ৩০০ অক্ষরের একটি বিষয় লিখুন।';

  @override
  String get aiErrCount => '১ থেকে ১০টি প্রশ্ন বেছে নিন।';

  @override
  String get aiErrQuestion => '৩ থেকে ৫০০ অক্ষরের একটি প্রশ্ন লিখুন।';

  @override
  String get attTitle => 'উপস্থিতি';

  @override
  String get attSessionTitle => 'সেশনের নাম (যেমন \"সপ্তাহ ৩\")';

  @override
  String get attMinutes => 'কত মিনিট খোলা থাকবে (১ থেকে ১২০)';

  @override
  String get attOpen => 'উপস্থিতি শুরু করুন';

  @override
  String get attClose => 'এখনই বন্ধ করুন';

  @override
  String get attCodeIs => 'ক্লাসকে এই কোডটি বলুন:';

  @override
  String attCounts(String n, String total) {
    return '$total জনের মধ্যে $n জন দিয়েছে';
  }

  @override
  String attSummaryLine(String p, String l, String e, String a) {
    return 'উপস্থিত $p, দেরি $l, ছুটি $e, অনুপস্থিত $a';
  }

  @override
  String get attPresent => 'উপস্থিত';

  @override
  String get attLate => 'দেরি';

  @override
  String get attExcused => 'ছুটি';

  @override
  String get attAbsent => 'অনুপস্থিত';

  @override
  String get attPending => 'এখনও না';

  @override
  String get attEnterCode => 'শিক্ষকের দেওয়া কোড';

  @override
  String get attMarkMe => 'আমাকে উপস্থিত দিন';

  @override
  String get attMarkedDone => 'আপনাকে উপস্থিত দেখানো হয়েছে।';

  @override
  String get attNone => 'এখনও কোনো সেশন নেই।';

  @override
  String get attErrCode => 'কোডটি সঠিক নয়।';

  @override
  String get attErrOpen => 'একটি সেশন ইতিমধ্যে খোলা আছে।';

  @override
  String get attErrMinutes => '১ থেকে ১২০ মিনিট বেছে নিন।';

  @override
  String get progTitle => 'অগ্রগতি';

  @override
  String get progNote =>
      'শুধু প্রকাশিত নম্বর গণনা হয়। উপস্থিতিতে বন্ধ হওয়া সেশন গণনা হয়।';

  @override
  String progAssignments(String n, String total) {
    return 'জমা দেওয়া অ্যাসাইনমেন্ট: $total-এর মধ্যে $n';
  }

  @override
  String get progNoGrades => 'এখনও কোনো নম্বর প্রকাশ হয়নি।';

  @override
  String progAverage(String pct) {
    return 'প্রকাশিত নম্বরের গড়: $pct%';
  }

  @override
  String get progNoSessions => 'এখনও কোনো উপস্থিতির সেশন নেই।';

  @override
  String progAttendance(String n, String total, String pct) {
    return 'উপস্থিতি: $total-এর মধ্যে $n ($pct%)';
  }

  @override
  String progLessons(String n, String total) {
    return 'শেষ করা পাঠ: $total-এর মধ্যে $n';
  }

  @override
  String get eotTitle => 'টার্ম শেষ করুন';

  @override
  String get eotBody =>
      'এতে ক্লাস আর্কাইভ হবে এবং রিমাইন্ডার বন্ধ হবে। কিছু মুছে যাবে না।';

  @override
  String get hubClassroomCounts => 'ক্লাসরুমের সংখ্যা';

  @override
  String get scTitle => 'ক্লাসরুমের সংখ্যা';

  @override
  String get scNote =>
      'শুধু সংখ্যা। কোনো নাম বা নম্বর নেই। ৫-এর কম সংখ্যা লুকানো থাকে।';

  @override
  String get scFewer => '৫-এর কম';

  @override
  String get scClassesActive => 'চলমান ক্লাস';

  @override
  String get scClassesArchived => 'আর্কাইভ করা ক্লাস';

  @override
  String get scStudents => 'ক্লাসে থাকা শিক্ষার্থী';

  @override
  String get scTeachers => 'শিক্ষক';

  @override
  String get scAssignments => 'প্রকাশিত অ্যাসাইনমেন্ট';

  @override
  String get scQuizzes => 'প্রকাশিত কুইজ';

  @override
  String get scSessions => 'উপস্থিতির সেশন';
}
