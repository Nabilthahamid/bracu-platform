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

  @override
  String get hubProfile => 'My profile';

  @override
  String get hubProfileSub => 'Headline, education, work and skills';

  @override
  String get hubPrivacy => 'Privacy and consents';

  @override
  String get hubPrivacySub => 'Choose what we may do with your data';

  @override
  String get hubVerify => 'Verification';

  @override
  String get hubVerifySub => 'Your status and alumni record claim';

  @override
  String get hubStaffQueue => 'Verification queue';

  @override
  String get hubStaffQueueSub => 'Staff only: approve or reject';

  @override
  String get profileTitle => 'My profile';

  @override
  String get headlineLabel => 'Headline';

  @override
  String get bioLabel => 'About me';

  @override
  String get batchYearLabel => 'Batch / graduation year';

  @override
  String get cityLabel => 'City';

  @override
  String get countryLabel => 'Country';

  @override
  String get linkedinLabel => 'LinkedIn link (https://...)';

  @override
  String get githubLabel => 'GitHub link (https://...)';

  @override
  String get visibilityLabel => 'Who can see my profile';

  @override
  String get visibilityPublic => 'Everyone signed in';

  @override
  String get visibilityBracuOnly => 'Verified BRACU members';

  @override
  String get visibilityPrivate => 'Only me';

  @override
  String get visibilityHelp =>
      'Private profiles do not appear in search or mentor lists.';

  @override
  String get saveButton => 'Save';

  @override
  String get savedMessage => 'Saved.';

  @override
  String get alumniBadge => 'Verified alumni';

  @override
  String get educationTitle => 'Education';

  @override
  String get workTitle => 'Work';

  @override
  String get skillsTitle => 'Skills';

  @override
  String get addButton => 'Add';

  @override
  String get deleteButton => 'Delete';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get noneYet => 'Nothing added yet.';

  @override
  String get institutionLabel => 'School / university';

  @override
  String get degreeLabel => 'Degree';

  @override
  String get fieldLabel => 'Field of study';

  @override
  String get startYearLabel => 'Start year';

  @override
  String get endYearLabel => 'End year';

  @override
  String get jobTitleLabel => 'Job title';

  @override
  String get companyLabel => 'Company';

  @override
  String get currentJobLabel => 'I work here now';

  @override
  String get descriptionLabel => 'Description (optional)';

  @override
  String get skillLabel => 'Skill';

  @override
  String get levelLabel => 'Level (1 to 5)';

  @override
  String get errHeadlineLong => 'Headline must be 200 characters or fewer.';

  @override
  String get errBioLong => 'About me must be 2000 characters or fewer.';

  @override
  String get errUrlInvalid => 'Links must start with https://';

  @override
  String get errYearInvalid => 'Enter a valid year or number.';

  @override
  String get errYearOrder => 'End year cannot be before start year.';

  @override
  String get errRequired => 'Please fill in the required field.';

  @override
  String get errPermission => 'You are not allowed to do that.';

  @override
  String get errNotFound => 'Not found.';

  @override
  String get errInvalidInput => 'Those values were not accepted.';

  @override
  String get loadingFailed => 'Could not load. Pull back and try again.';

  @override
  String get privacyTitle => 'Privacy and consents';

  @override
  String get privacyIntro =>
      'Each choice is separate. You can change your mind at any time.';

  @override
  String get consentAiTitle => 'AI processing';

  @override
  String get consentAiDesc =>
      'Let AI helpers read your questions and documents. If off, AI features are disabled for you.';

  @override
  String get consentAdmissionsTitle => 'Share admission results';

  @override
  String get consentAdmissionsDesc =>
      'Show your admission result to other verified users. If off, it stays private.';

  @override
  String get consentProfileTitle => 'Profile visibility';

  @override
  String get consentProfileDesc =>
      'Let other users find and see your profile. If off, mentor matching and booking are limited.';

  @override
  String get consentAnalyticsTitle => 'Analytics';

  @override
  String get consentAnalyticsDesc =>
      'Count your activity in OCSAR\'s impact dashboard. If off, you are left out of per-person counts.';

  @override
  String get requestsTitle => 'Your data rights';

  @override
  String get requestAccess => 'Ask for a copy of my data';

  @override
  String get requestCorrect => 'Ask to correct my data';

  @override
  String get requestErase => 'Ask to delete my data';

  @override
  String get requestWithdraw => 'Withdraw consent';

  @override
  String get requestDetailLabel => 'Details (optional)';

  @override
  String get requestSend => 'Send request';

  @override
  String get requestSent => 'Request sent. OCSAR will reply.';

  @override
  String get requestHistory => 'Your requests';

  @override
  String get requestStatusOpen => 'Open';

  @override
  String get requestStatusInProgress => 'In progress';

  @override
  String get requestStatusDone => 'Done';

  @override
  String get requestStatusRejected => 'Declined';

  @override
  String get eraseWarning =>
      'Deleting removes your profile, skills, files and login. This cannot be undone.';

  @override
  String get verifyTitle => 'Verification';

  @override
  String get verifyStatusTitle => 'Your verification';

  @override
  String get verifyNone => 'No verification yet.';

  @override
  String get verifyApproved => 'Approved';

  @override
  String get verifyPending => 'Pending';

  @override
  String get verifyRejected => 'Not approved';

  @override
  String get methodBracuEmail => 'BRACU email';

  @override
  String get methodAlumniRecord => 'Alumni record';

  @override
  String get methodManualReview => 'Manual review';

  @override
  String get claimTitle => 'Claim your alumni record';

  @override
  String get claimHelp =>
      'OCSAR gave you a claim code. Paste it here to link your record. Each code works once.';

  @override
  String get claimTokenLabel => 'Claim code';

  @override
  String get claimButton => 'Claim record';

  @override
  String get claimDone => 'Done. You are now verified as alumni.';

  @override
  String get errClaimInvalid =>
      'That code is wrong or has expired. Ask OCSAR for a new one.';

  @override
  String get errClaimDifferentEmail =>
      'This code was issued to a different email address.';

  @override
  String get errClaimNotActive => 'Confirm your email first, then try again.';

  @override
  String get errClaimEmpty => 'Paste your claim code.';

  @override
  String get staffQueueTitle => 'Verification queue';

  @override
  String get approveButton => 'Approve';

  @override
  String get rejectButton => 'Reject';

  @override
  String get queueEmpty => 'Nothing waiting.';

  @override
  String get reviewDone => 'Decision saved.';

  @override
  String get staffOnly => 'This page is for OCSAR staff.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetEmailSent =>
      'If that address has an account, we sent a reset link.';

  @override
  String get resetTitle => 'Choose a new password';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get updatePasswordButton => 'Update password';

  @override
  String get passwordUpdated => 'Password updated.';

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
  String get hubForum => 'Q&A forum';

  @override
  String get hubForumSub => 'Ask questions and answer others';

  @override
  String get hubModeration => 'Moderation queue';

  @override
  String get hubModerationSub => 'Staff only: reported posts';

  @override
  String get forumTitle => 'Q&A forum';

  @override
  String get forumSearchHint => 'Search questions';

  @override
  String get forumTabNewest => 'Newest';

  @override
  String get forumTabTop => 'Top';

  @override
  String get forumTabUnanswered => 'Unanswered';

  @override
  String get forumAskButton => 'Ask a question';

  @override
  String get forumEmpty => 'No questions yet. Be the first to ask.';

  @override
  String get forumEmptySearch => 'No questions match your search.';

  @override
  String get forumRetry => 'Try again';

  @override
  String forumAnswerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers',
      one: '1 answer',
      zero: 'No answers yet',
    );
    return '$_temp0';
  }

  @override
  String get forumAlumniBadge => 'Alumni';

  @override
  String get forumAnonymous => 'Anonymous';

  @override
  String get forumEdited => 'edited';

  @override
  String get forumAccepted => 'Accepted answer';

  @override
  String get forumAcceptButton => 'Accept this answer';

  @override
  String get forumUpvote => 'Vote up';

  @override
  String get forumDownvote => 'Vote down';

  @override
  String get forumYourAnswer => 'Your answer';

  @override
  String get forumPostAnswer => 'Post answer';

  @override
  String get forumAddComment => 'Add a comment';

  @override
  String get forumPostComment => 'Comment';

  @override
  String get forumEdit => 'Edit';

  @override
  String get forumDelete => 'Delete';

  @override
  String get forumReport => 'Report';

  @override
  String get forumSave => 'Save';

  @override
  String get forumCancel => 'Cancel';

  @override
  String get forumDeleteConfirm => 'Delete this? You cannot undo it.';

  @override
  String get forumReportTitle => 'Why are you reporting this?';

  @override
  String get forumReasonScam => 'Scam';

  @override
  String get forumReasonSpam => 'Spam';

  @override
  String get forumReasonHarassment => 'Harassment';

  @override
  String get forumReasonWrongInfo => 'Wrong information';

  @override
  String get forumReasonOther => 'Other';

  @override
  String get forumNoticePosted => 'Posted.';

  @override
  String get forumNoticeReported => 'Thanks. Staff will look at it.';

  @override
  String get forumNoticeDeleted => 'Deleted.';

  @override
  String get forumNoticeEdited => 'Saved.';

  @override
  String get forumNoticeResolved => 'Done.';

  @override
  String get forumErrRateLimited =>
      'You have reached today\'s limit. Please try again tomorrow.';

  @override
  String get forumErrNotAllowed => 'You are not allowed to do that.';

  @override
  String get forumErrNotFound => 'This post is no longer available.';

  @override
  String get forumErrInvalid => 'Please check what you wrote and try again.';

  @override
  String get forumErrAlreadyReported => 'You already reported this.';

  @override
  String get forumErrNetwork =>
      'Cannot reach the server. Check your connection and try again.';

  @override
  String get forumErrUnknown => 'Something went wrong. Please try again.';

  @override
  String get askTitle => 'Ask a question';

  @override
  String get askTitleLabel => 'Title';

  @override
  String get askBodyLabel => 'Details (optional)';

  @override
  String get askTagsLabel => 'Tags (up to 5)';

  @override
  String get askAnonymousLabel => 'Post anonymously';

  @override
  String get askAnonymousExplain =>
      'Other members will not see your name. Staff can see it if the question is reported.';

  @override
  String get askSubmit => 'Post question';

  @override
  String get askTitleTooShort => 'The title needs at least 10 characters.';

  @override
  String get askTitleTooLong => 'The title can be at most 250 characters.';

  @override
  String get askBodyTooLong => 'The details can be at most 10000 characters.';

  @override
  String get askTooManyTags => 'You can pick at most 5 tags.';

  @override
  String get modTitle => 'Moderation queue';

  @override
  String get modEmpty => 'No reports are waiting.';

  @override
  String get modDismiss => 'Dismiss';

  @override
  String get modRemove => 'Remove';

  @override
  String get modRestore => 'Restore';

  @override
  String get modReveal => 'Reveal author';

  @override
  String get modRevealConfirm =>
      'Revealing the author is recorded in the audit log. Continue?';

  @override
  String modRevealed(String name) {
    return 'Author: $name';
  }

  @override
  String modReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports',
      one: '1 report',
    );
    return '$_temp0';
  }

  @override
  String get modAnonymousQuestion => 'Anonymous question';

  @override
  String get modNoteLabel => 'Note (optional)';

  @override
  String get modTagsTitle => 'Tags';

  @override
  String get modTagHint => 'New tag name';

  @override
  String get modTagAdd => 'Add tag';

  @override
  String get modTagRetire => 'Retire';

  @override
  String get modTagActivate => 'Activate';

  @override
  String get pfAdd => 'Add';

  @override
  String get pfBio => 'About me';

  @override
  String get pfBloodGroup => 'Blood group';

  @override
  String get pfChangePhoto => 'Change photo';

  @override
  String pfCompleteness(int score) {
    return 'Profile $score% complete';
  }

  @override
  String get pfContactEmail => 'Contact email';

  @override
  String get pfCurrentlyWorking => 'I currently work here';

  @override
  String get pfCvAutofillNote =>
      'Importing a CV fills the form for you to check. Nothing is saved until you press Save.';

  @override
  String get pfCvHave => 'A CV is uploaded';

  @override
  String get pfCvNone => 'No CV uploaded yet';

  @override
  String get pfCvOpen => 'Open CV';

  @override
  String get pfCvReplace => 'Replace CV';

  @override
  String get pfCvRules =>
      'PDF only, up to 5 MB. Only you and staff can open it.';

  @override
  String get pfCvUpload => 'Upload CV';

  @override
  String get pfDelete => 'Delete';

  @override
  String get pfDescription => 'Description';

  @override
  String get pfDob => 'Date of birth';

  @override
  String get pfEdit => 'Edit';

  @override
  String get pfEduCgpa => 'CGPA';

  @override
  String get pfEduClass => 'Class or grade';

  @override
  String get pfEduDegree => 'Degree';

  @override
  String get pfEduInstitution => 'Institution';

  @override
  String get pfEduPassingYear => 'Passing year';

  @override
  String get pfEduProgram => 'Program or major';

  @override
  String get pfEduVerifyNote =>
      'BRAC University entries can be verified by staff.';

  @override
  String get pfErrBioLong => 'Keep it under 500 characters';

  @override
  String get pfErrCgpa => 'Enter a number from 0 to 4.00';

  @override
  String get pfErrDateOrder => 'End date must be after the start date';

  @override
  String get pfErrDescriptionLong => 'Keep it under 500 characters';

  @override
  String get pfErrDob => 'Enter a valid date of birth';

  @override
  String get pfErrEmail => 'Enter a valid email address';

  @override
  String get pfErrFileSize => 'The file is larger than 5 MB';

  @override
  String get pfErrFileType => 'Only PDF files are allowed';

  @override
  String get pfErrHeadlineLong => 'Keep it under 160 characters';

  @override
  String get pfErrObjectiveLong => 'Keep it under 300 characters';

  @override
  String get pfErrPhone => 'Enter a valid phone number';

  @override
  String get pfErrRequired => 'This field is required';

  @override
  String get pfErrTooManySkills => 'You can add up to 30 skills';

  @override
  String get pfErrUrl => 'Links must start with https://';

  @override
  String get pfErrYear => 'Enter a valid year';

  @override
  String get pfErrYearOrder => 'End year must not be before start year';

  @override
  String get pfFullName => 'Full name';

  @override
  String get pfGender => 'Gender';

  @override
  String get pfGenderFemale => 'Female';

  @override
  String get pfGenderMale => 'Male';

  @override
  String get pfGenderOther => 'Other';

  @override
  String get pfGithub => 'GitHub';

  @override
  String get pfJobCompany => 'Company';

  @override
  String get pfJobDepartment => 'Department';

  @override
  String get pfJobDuties => 'Duties';

  @override
  String get pfJobEnd => 'End date';

  @override
  String get pfJobPosition => 'Position';

  @override
  String get pfJobStart => 'Start date';

  @override
  String get pfLangBasic => 'Basic';

  @override
  String get pfLangFluent => 'Fluent';

  @override
  String get pfLangGood => 'Good';

  @override
  String get pfLangName => 'Language';

  @override
  String get pfLangRead => 'Read';

  @override
  String get pfLangSpeak => 'Speak';

  @override
  String get pfLangWrite => 'Write';

  @override
  String get pfLevelHidden => 'Only me';

  @override
  String get pfLevelMembers => 'Members';

  @override
  String get pfLevelPublic => 'Everyone';

  @override
  String get pfLink => 'Link';

  @override
  String get pfLinkedin => 'LinkedIn';

  @override
  String get pfLinksHttps => 'Links must start with https://';

  @override
  String get pfListEmpty => 'Nothing added yet';

  @override
  String get pfMemberTitle => 'Member profile';

  @override
  String get pfMissing => 'Still missing';

  @override
  String get pfNationality => 'Nationality';

  @override
  String get pfNothingYet => 'Nothing to show yet';

  @override
  String get pfObjective => 'Career objective';

  @override
  String get pfOngoing => 'Ongoing';

  @override
  String get pfOpenHiring => 'Hiring';

  @override
  String get pfOpenInternships => 'Internships';

  @override
  String get pfOpenMentoring => 'Mentoring';

  @override
  String get pfOpenReferrals => 'Referrals';

  @override
  String get pfOpenTo => 'Open to';

  @override
  String get pfPhone => 'Phone';

  @override
  String get pfPortfolio => 'Portfolio';

  @override
  String get pfPrTitle => 'Project title';

  @override
  String get pfRefContact => 'Contact';

  @override
  String get pfRefName => 'Name';

  @override
  String get pfRefOrganization => 'Organization';

  @override
  String get pfRefPrivateNote => 'References are seen only by you and staff.';

  @override
  String get pfRefRelation => 'Relationship';

  @override
  String get pfReligion => 'Religion';

  @override
  String get pfSecContact => 'Contact';

  @override
  String get pfSecCv => 'CV';

  @override
  String get pfSecEducation => 'Academic qualifications';

  @override
  String get pfSecEmployment => 'Employment';

  @override
  String get pfSecLanguages => 'Languages';

  @override
  String get pfSecObjective => 'Career objective';

  @override
  String get pfSecPersonal => 'Personal details';

  @override
  String get pfSecProjects => 'Projects';

  @override
  String get pfSecReferences => 'References';

  @override
  String get pfSecSkills => 'Skills';

  @override
  String get pfSecTraining => 'Training and certificates';

  @override
  String get pfSkillBeginner => 'Beginner';

  @override
  String pfSkillCount(int count, int max) {
    return '$count of $max skills';
  }

  @override
  String get pfSkillExpert => 'Expert';

  @override
  String get pfSkillIntermediate => 'Intermediate';

  @override
  String get pfSkillSearch => 'Search or add a skill';

  @override
  String get pfTrAttach => 'Attach certificate (optional)';

  @override
  String get pfTrAttached => 'Certificate attached';

  @override
  String get pfTrProvider => 'Provider';

  @override
  String get pfTrTitle => 'Training title';

  @override
  String get pfVerifiedByStaff => 'Verified by staff';

  @override
  String get pfYear => 'Year';

  @override
  String get opTitle => 'Opportunities';

  @override
  String get opSearchHint => 'Search jobs, internships, scholarships';

  @override
  String get opFilters => 'Filters';

  @override
  String get opClear => 'Clear';

  @override
  String get opApplyFilters => 'Apply';

  @override
  String get opLocation => 'Location';

  @override
  String get opRemote => 'Remote';

  @override
  String get opHasReferral => 'Referral possible';

  @override
  String get opDeadlineSoon => 'Deadline within 7 days';

  @override
  String get opSortNewest => 'Newest';

  @override
  String get opSortDeadline => 'Deadline';

  @override
  String get opEmpty => 'No opportunities match.';

  @override
  String get opRetry => 'Try again';

  @override
  String get opPostButton => 'Post';

  @override
  String get opMyPosts => 'My posts';

  @override
  String get opTypeJob => 'Job';

  @override
  String get opTypeInternship => 'Internship';

  @override
  String get opTypeScholarship => 'Scholarship';

  @override
  String get opTypeFellowship => 'Fellowship';

  @override
  String get opTypeHackathon => 'Hackathon';

  @override
  String opDeadlineOn(String date) {
    return 'Deadline $date';
  }

  @override
  String get opDetailTitle => 'Opportunity';

  @override
  String get opSkillsRequired => 'Skills asked for';

  @override
  String opMinCgpaIs(String value) {
    return 'Minimum CGPA: $value';
  }

  @override
  String opDegreeIs(String degree) {
    return 'Degree: $degree';
  }

  @override
  String opFitScore(int score) {
    return 'Fit $score%';
  }

  @override
  String opMissingSkills(String skills) {
    return 'Missing: $skills';
  }

  @override
  String get opNotEligible =>
      'You may not meet the CGPA or degree requirement.';

  @override
  String get opEligibilityUnknown =>
      'Add your CGPA and degree to your profile to check eligibility.';

  @override
  String get opApply => 'Apply';

  @override
  String get opAskReferral => 'Ask for a referral';

  @override
  String get opShare => 'Share';

  @override
  String get opReport => 'Report';

  @override
  String get opReported => 'Thank you. Staff will look at this post.';

  @override
  String get opLeavingTitle => 'You are leaving the app';

  @override
  String get opLeavingBody =>
      'This link belongs to the poster, not to OCSAR. Never pay money or share your NID, passport, bank details or an OTP to apply.';

  @override
  String get opContinue => 'Continue';

  @override
  String get opCancel => 'Cancel';

  @override
  String get opReportTitle => 'Why are you reporting this?';

  @override
  String get opReasonScam => 'Looks like a scam';

  @override
  String get opReasonSpam => 'Spam';

  @override
  String get opReasonWrong => 'Wrong information';

  @override
  String get opReasonHarass => 'Harassment';

  @override
  String get opReasonOther => 'Other';

  @override
  String get opDisclaimer =>
      'Posted by a member and approved by OCSAR staff. OCSAR does not guarantee any employer.';

  @override
  String get opPostTitle => 'Post an opportunity';

  @override
  String get opEditTitle => 'Edit post';

  @override
  String get opReviewNotice =>
      'OCSAR staff review every post before others can see it.';

  @override
  String get opFieldTitle => 'Title';

  @override
  String get opFieldOrganization => 'Organization';

  @override
  String get opFieldDescription => 'Description';

  @override
  String get opFieldSkills => 'Required skills';

  @override
  String get opFieldSkillsHelp => 'Separate with commas';

  @override
  String get opFieldMinCgpa => 'Minimum CGPA (optional)';

  @override
  String get opFieldDegree => 'Degree (optional)';

  @override
  String get opFieldDeadline => 'Deadline (optional)';

  @override
  String get opFieldLink => 'Apply link';

  @override
  String get opFieldLinkHelp =>
      'https only. Short links such as bit.ly are not allowed.';

  @override
  String get opFieldEmail => 'Apply email';

  @override
  String get opFieldHasReferral => 'I can give referrals for this post';

  @override
  String get opIssueTitleShort => 'The title needs at least 5 characters.';

  @override
  String get opIssueTitleLong => 'The title is too long.';

  @override
  String get opIssueOrganization => 'Enter the organization.';

  @override
  String get opIssueDescShort =>
      'The description needs at least 20 characters.';

  @override
  String get opIssueDescLong => 'The description is too long.';

  @override
  String get opIssueSkills => 'Up to 15 skills.';

  @override
  String get opIssueCgpa => 'CGPA must be between 0 and 4.';

  @override
  String get opIssueDeadline => 'The deadline must be in the future.';

  @override
  String get opIssueContact => 'Give an apply link or an email.';

  @override
  String get opPreview => 'Preview';

  @override
  String get opPreviewHint => 'This is how the post will look after approval.';

  @override
  String get opBackToForm => 'Back';

  @override
  String get opSubmit => 'Send for review';

  @override
  String get opSubmitted =>
      'Sent. Staff will review it, and you will get a notification.';

  @override
  String get opMyPostsEmpty => 'You have no posts yet.';

  @override
  String get opStatusPending => 'Pending';

  @override
  String get opStatusApproved => 'Approved';

  @override
  String get opStatusRejected => 'Rejected';

  @override
  String get opStatusFlagged => 'Under review';

  @override
  String get opStatusRemoved => 'Removed';

  @override
  String get opStatusClosed => 'Closed';

  @override
  String opRejectedBecause(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get opWaitingReview => 'Waiting for staff review.';

  @override
  String get opEdit => 'Edit';

  @override
  String get opClosePost => 'Close';

  @override
  String get opModerationTitle => 'Review opportunities';

  @override
  String get opQueueEmpty => 'Nothing to review.';

  @override
  String get opApprove => 'Approve';

  @override
  String get opReject => 'Reject';

  @override
  String get opHold => 'Hold';

  @override
  String get opRejectTitle => 'Reject this post';

  @override
  String get opRejectReason => 'Reason (required)';

  @override
  String get opBack => 'Back';

  @override
  String opScamScore(String score) {
    return 'Scam hint $score';
  }

  @override
  String opReports(int count) {
    return '$count reports';
  }

  @override
  String get opSignalFee => 'Asks for a fee';

  @override
  String get opSignalChat => 'Chat app only';

  @override
  String get opSignalCompany => 'Unknown company';

  @override
  String get opSignalSensitive => 'Asks for ID or bank data';

  @override
  String get opSignalPressure => 'Pressure wording';

  @override
  String get opSignalTooGood => 'Too good to be true';

  @override
  String get opSettingsTitle => 'Who can post';

  @override
  String get opSettingsHelp => 'Choose who may post opportunities.';

  @override
  String get opModeVerified => 'Any verified member';

  @override
  String get opModeAlumni => 'Alumni and staff';

  @override
  String get opModeStaff => 'Staff only';

  @override
  String get opSettingsSaved => 'Saved.';

  @override
  String get opErrNotAllowed => 'You are not allowed to do this.';

  @override
  String get opErrLimit =>
      'You reached a limit. Finish or withdraw an open request, or try again tomorrow.';

  @override
  String get opErrNotFound => 'This post or request is not available.';

  @override
  String get opErrNetwork => 'No connection. Try again.';

  @override
  String get opErrUnknown => 'Something went wrong.';

  @override
  String get opErrInvalid => 'Please check the form.';

  @override
  String get opErrLink =>
      'The link must start with https:// and must not be a short link or an IP address.';

  @override
  String get opErrEmail => 'Enter a valid email address.';

  @override
  String get opErrCandidate => 'This person cannot be asked for a referral.';

  @override
  String get opErrResume => 'Choose one of your own uploaded files.';

  @override
  String get opErrDuplicate => 'You already asked this person about this post.';

  @override
  String get opErrTransition => 'This change is not allowed.';

  @override
  String get opErrReason => 'A reason is required.';

  @override
  String get opErrHasReferral => 'Only alumni can offer referrals.';

  @override
  String get opErrAlreadyReported => 'You already reported this post.';

  @override
  String get rfRequestTitle => 'Ask for a referral';

  @override
  String get rfChoosePerson => 'Who do you want to ask?';

  @override
  String get rfReasonPoster => 'Posted this';

  @override
  String get rfReasonColleague => 'Works there';

  @override
  String get rfChooseResume => 'Attach a file';

  @override
  String get rfNoResume => 'You have no uploaded CV or resume yet.';

  @override
  String get rfUploadCv => 'Upload a CV';

  @override
  String get rfMessage => 'Message (optional)';

  @override
  String get rfMessageHelp => 'Up to 500 characters';

  @override
  String get rfIssueCandidate => 'Choose a person.';

  @override
  String get rfIssueResume => 'Attach a file.';

  @override
  String get rfIssueMessage => 'The message is too long.';

  @override
  String get rfSend => 'Send request';

  @override
  String get rfRequestSent => 'Request sent.';

  @override
  String get rfNoCandidates => 'Nobody can be asked for this post.';

  @override
  String get rfMyReferrals => 'My referrals';

  @override
  String get rfMineEmpty => 'You have not asked for any referral.';

  @override
  String rfAskedPerson(String name) {
    return 'Asked: $name';
  }

  @override
  String get rfWithdraw => 'Withdraw';

  @override
  String get rfStatusRequested => 'Requested';

  @override
  String get rfStatusReferred => 'Referred';

  @override
  String get rfStatusInterview => 'Interview';

  @override
  String get rfStatusOffer => 'Offer';

  @override
  String get rfStatusRejected => 'Not selected';

  @override
  String get rfStatusWithdrawn => 'Withdrawn';

  @override
  String get rfStatusDeclined => 'Declined';

  @override
  String get rfInboxTitle => 'Referral requests';

  @override
  String get rfInboxEmpty => 'No requests yet.';

  @override
  String rfForPost(String title) {
    return 'For: $title';
  }

  @override
  String get rfOpenResume => 'Open resume';

  @override
  String get rfMoveReferred => 'I referred them';

  @override
  String get rfMoveDeclined => 'Decline';

  @override
  String get rfMoveInterview => 'Interview started';

  @override
  String get rfMoveOffer => 'Got an offer';

  @override
  String get rfMoveRejected => 'Not selected';

  @override
  String get rfPlacementsTitle => 'Placements';

  @override
  String get rfPlacementsHelp => 'Only verified placements are counted.';

  @override
  String get rfPlacementsEmpty => 'Nothing waiting.';

  @override
  String rfVia(String name) {
    return 'via $name';
  }

  @override
  String get rfCreatePlacement => 'Create';

  @override
  String get rfVerifyPlacement => 'Verify';

  @override
  String get hubOpportunities => 'Opportunities';

  @override
  String get hubMyReferrals => 'My referrals';

  @override
  String get hubReferralInbox => 'Referral requests';

  @override
  String get hubOppModeration => 'Review opportunities';

  @override
  String get hubPlacements => 'Placements';

  @override
  String get hubOppSettings => 'Who can post';

  @override
  String get navHome => 'Home';

  @override
  String get navOpportunities => 'Opportunities';

  @override
  String get navForum => 'Forum';

  @override
  String get navReferrals => 'Referrals';

  @override
  String get navProfile => 'Profile';

  @override
  String get navDarkMode => 'Dark mode';

  @override
  String get dashSubtitle => 'Here is what is happening on your network.';

  @override
  String get dashStrength => 'Profile strength';

  @override
  String get dashComplete => 'Complete your profile';

  @override
  String get dashOpenReferrals => 'Open referrals';

  @override
  String get dashOpenOpps => 'Open opportunities';

  @override
  String get dashLatest => 'Latest opportunities';

  @override
  String get dashSeeAll => 'See all';

  @override
  String get dashQuick => 'Quick actions';

  @override
  String get dashStaff => 'Staff tools';

  @override
  String get dashNoOpps => 'No opportunities yet.';

  @override
  String get dashYou => 'You';

  @override
  String get pfAbout => 'About';

  @override
  String get pfStrength => 'Profile strength';

  @override
  String get pfVerifiedMember => 'Verified member';

  @override
  String get pfAddInfo => 'Add';

  @override
  String get pfLocation => 'Location';

  @override
  String get pfContactLinks => 'Links';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get offersTitle => 'What I offer';

  @override
  String get offersHelp =>
      'Choose what students may ask you for. You can change this at any time.';

  @override
  String get offerReferrals => 'Referrals';

  @override
  String get offerReferralsSub =>
      'Students may ask you to refer them for a role.';

  @override
  String get offerMeetings => 'Meetings';

  @override
  String get offerMeetingsSub => 'Students may ask you for a short meeting.';

  @override
  String get offerMentoring => 'Mentoring';

  @override
  String get offerMentoringSub => 'Ongoing guidance for a few students.';

  @override
  String get offerResumeReview => 'Resume review';

  @override
  String get offerResumeReviewSub =>
      'Look over a student\'s CV or statement of purpose.';

  @override
  String get offerTalks => 'Give talks';

  @override
  String get offerTalksSub => 'Speak at events organised by OCSAR.';

  @override
  String get offersSave => 'Save';

  @override
  String get offersSaved => 'Saved.';

  @override
  String get hubOffers => 'What I offer';

  @override
  String get hubOffersSub => 'Referrals, meetings, mentoring';

  @override
  String get scamTitle => 'Scam keywords';

  @override
  String get scamHelp =>
      'Words that raise a post\'s scam score. Each is a case-insensitive pattern. The weights are fixed.';

  @override
  String get scamSignal => 'Signal';

  @override
  String get scamPattern => 'Keyword or pattern';

  @override
  String get scamAdd => 'Add';

  @override
  String get scamDelete => 'Delete';

  @override
  String get scamUpfrontFee => 'Upfront fee';

  @override
  String get scamChatApp => 'Chat app only';

  @override
  String get scamSensitive => 'Sensitive data';

  @override
  String get scamPressure => 'Pressure';

  @override
  String get scamTooGood => 'Too good to be true';

  @override
  String get scamErrPattern =>
      'That pattern is not valid. Use 2 to 300 characters and a valid regular expression.';

  @override
  String get hubScam => 'Scam keywords';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifEmpty => 'No notifications yet.';

  @override
  String get notifMarkAll => 'Mark all as read';

  @override
  String get evTitle => 'Events';

  @override
  String get evUpcoming => 'Upcoming';

  @override
  String get evPast => 'Past';

  @override
  String get evEmpty => 'No events here yet.';

  @override
  String get evGoing => 'I\'m going';

  @override
  String get evNotGoing => 'Cancel my seat';

  @override
  String get evFull => 'Full';

  @override
  String get evCancelled => 'Cancelled';

  @override
  String get evJoinLink => 'Join link';

  @override
  String get evNew => 'New event';

  @override
  String get evCancelEvent => 'Cancel event';

  @override
  String get evFormTitle => 'New event';

  @override
  String get evFieldTitle => 'Title';

  @override
  String get evFieldDescription => 'Description';

  @override
  String get evFieldVenue => 'Venue';

  @override
  String get evFieldCity => 'City';

  @override
  String get evFieldUrl => 'Online link (optional)';

  @override
  String get evFieldCapacity => 'Capacity (optional)';

  @override
  String get evStarts => 'Starts';

  @override
  String get evEnds => 'Ends';

  @override
  String get evCreate => 'Create event';

  @override
  String get evCreated => 'Event created.';

  @override
  String get evIssueTitle => 'The title must be 4 to 200 characters.';

  @override
  String get evIssueTime => 'Pick a start in the future and an end after it.';

  @override
  String get evIssueCapacity => 'Capacity must be between 1 and 10000.';

  @override
  String get evIssueLink => 'The link must start with https://';

  @override
  String get anTitle => 'Announcements';

  @override
  String get anEmpty => 'No announcements right now.';

  @override
  String get anPost => 'Post announcement';

  @override
  String get anFieldTitle => 'Title';

  @override
  String get anFieldBody => 'Message';

  @override
  String get anPosted => 'Posted. Every active member got a notification.';

  @override
  String get anDelete => 'Delete';

  @override
  String get imTitle => 'Impact dashboard';

  @override
  String get imHelp =>
      'Totals only, no names. Placements count only after staff have verified them.';

  @override
  String get imMembers => 'Active members';

  @override
  String get imNew => 'New members';

  @override
  String get imPlacements => 'Verified placements';

  @override
  String get imOpps => 'Open opportunities';

  @override
  String get imReferrals => 'Referral requests';

  @override
  String get imQuestions => 'Forum questions';

  @override
  String get imEvents => 'Upcoming events';

  @override
  String get imRsvps => 'Event sign-ups';

  @override
  String get imByStatus => 'Referrals by status';

  @override
  String get imNoReferrals => 'No referral requests yet.';

  @override
  String get hubEvents => 'Events';

  @override
  String get hubEventsSub => 'Meet the community';

  @override
  String get hubAnnouncements => 'Announcements';

  @override
  String get hubAnnouncementsSub => 'News from OCSAR';

  @override
  String get hubImpact => 'Impact dashboard';

  @override
  String get hubImpactSub => 'Verified outcomes and activity';

  @override
  String evSpotsLeft(int n) {
    return '$n spots left';
  }

  @override
  String evGoingCount(int n) {
    return '$n going';
  }

  @override
  String imDaysLabel(int n) {
    return 'Last $n days';
  }

  @override
  String get mtTitle => 'Meetings';

  @override
  String get mtAsk => 'Ask for a meeting';

  @override
  String get mtEmpty => 'No meetings yet. Ask an alumnus for a meeting.';

  @override
  String get mtStatusRequested => 'Waiting for a time';

  @override
  String get mtStatusScheduled => 'Scheduled';

  @override
  String get mtStatusCompleted => 'Done';

  @override
  String get mtStatusCancelled => 'Cancelled';

  @override
  String get mtStatusDeclined => 'Declined';

  @override
  String get mtKindOfficeHour => 'Office hour';

  @override
  String get mtKindMock => 'Mock interview';

  @override
  String get mtKindOther => 'Other';

  @override
  String mtWith(String name) {
    return 'With $name';
  }

  @override
  String get mtOffers => 'Offered times';

  @override
  String get mtNoOffers => 'No time offered yet. Offer one.';

  @override
  String get mtOfferedByYou => 'You offered';

  @override
  String get mtOfferedByThem => 'They offered';

  @override
  String get mtAccept => 'Accept';

  @override
  String get mtDeclineOffer => 'Decline';

  @override
  String get mtWithdraw => 'Withdraw';

  @override
  String get mtOfferTime => 'Offer a time';

  @override
  String get mtDeclineRequest => 'Decline request';

  @override
  String get mtCancel => 'Cancel meeting';

  @override
  String get mtDone => 'Mark as done';

  @override
  String mtMinutes(int n) {
    return '$n min';
  }

  @override
  String get mtFormTitle => 'Ask for a meeting';

  @override
  String get mtWho => 'Who do you want to ask?';

  @override
  String get mtNoCandidates =>
      'No alumni are offering meetings right now. Please check again later.';

  @override
  String get mtTopic => 'What is it about?';

  @override
  String get mtMessage => 'Message (optional)';

  @override
  String get mtTimes => 'Times that suit you (optional, up to 3)';

  @override
  String get mtAddTime => 'Add a time';

  @override
  String get mtSend => 'Send request';

  @override
  String get mtSent => 'Request sent. The alumnus will reply with a time.';

  @override
  String get mtPickDate => 'Pick date and time';

  @override
  String get mtDuration => 'Length';

  @override
  String get mtTimeNote => 'Note: a link or a place (optional)';

  @override
  String get mtOfferSend => 'Send offer';

  @override
  String get mtDialogCancel => 'Close';

  @override
  String get mtIssueCandidate => 'Choose who to ask.';

  @override
  String get mtIssueTopic => 'The topic must be 4 to 200 characters.';

  @override
  String get mtIssueMessage =>
      'The message is too long (500 characters at most).';

  @override
  String get mtIssueTime =>
      'Each time must be from 15 minutes to 60 days from now.';

  @override
  String get mtIssueTooMany => 'You can add up to 3 times.';

  @override
  String get mtErrTime =>
      'That time is not valid. Choose a time from 15 minutes to 60 days ahead.';

  @override
  String get mtErrOverlap => 'One of you already has a meeting at that time.';

  @override
  String get hubMeetings => 'Meetings';

  @override
  String get hubMeetingsSub => 'Ask for or offer a time';

  @override
  String get mtReminderNote =>
      'You get a notification 1 hour before a meeting.';

  @override
  String get mtSearch => 'Search alumni by name or topic';

  @override
  String get mtNoMatch => 'No alumnus matches your search.';

  @override
  String get bizTitle => 'Member businesses';

  @override
  String get bizNotVerified => 'Listed by a member, not verified by OCSAR';

  @override
  String get bizCategories => 'Categories';

  @override
  String get bizAllListings => 'All listings';

  @override
  String get bizNewListings => 'New listings';

  @override
  String get bizEmpty => 'No listings here yet.';

  @override
  String get bizSearch => 'Search businesses';

  @override
  String get bizCityFilter => 'City';

  @override
  String get bizAdd => 'List my business';

  @override
  String get bizMine => 'My businesses';

  @override
  String get bizMemberStudent => 'Member: student';

  @override
  String get bizMemberAlumnus => 'Member: alumnus';

  @override
  String get bizLeaveTitle => 'You are leaving the app';

  @override
  String get bizLeaveBody => 'OCSAR does not check or guarantee this business.';

  @override
  String bizLeaveHost(String host) {
    return 'Website: $host';
  }

  @override
  String get bizOpen => 'Open';

  @override
  String get bizCancel => 'Cancel';

  @override
  String get bizDetails => 'Details';

  @override
  String get bizOpenLink => 'Open link';

  @override
  String get bizShare => 'Share';

  @override
  String get bizReport => 'Report';

  @override
  String get bizContact => 'Contact';

  @override
  String bizShareText(String name, String link) {
    return '$name on the BRACU platform: $link';
  }

  @override
  String get bizPostTitle => 'List your business';

  @override
  String get bizEditTitle => 'Edit listing';

  @override
  String get bizFName => 'Business name';

  @override
  String get bizFCategory => 'Category';

  @override
  String get bizFShort => 'Short description';

  @override
  String get bizFDetails => 'Details (optional)';

  @override
  String get bizFLink => 'Link to your website or page';

  @override
  String get bizFCity => 'City (optional)';

  @override
  String get bizFEmail => 'Contact email (optional)';

  @override
  String get bizFPhone => 'Contact phone (optional)';

  @override
  String get bizFShowContact => 'Show my contact details to members';

  @override
  String get bizFLogo => 'Logo (PNG or JPG, up to 2 MB)';

  @override
  String get bizFLogoPick => 'Choose a logo';

  @override
  String get bizFLogoRemove => 'Remove logo';

  @override
  String get bizFPreview => 'Preview';

  @override
  String get bizFReviewNote => 'Staff review your listing before it appears.';

  @override
  String get bizFSubmit => 'Send for review';

  @override
  String get bizFSaved => 'Sent. Staff will review it before it appears.';

  @override
  String get bizStatusPending => 'Waiting for review';

  @override
  String get bizStatusApproved => 'Visible';

  @override
  String get bizStatusRejected => 'Not approved';

  @override
  String get bizStatusFlagged => 'Under review (reported)';

  @override
  String get bizStatusHidden => 'Hidden';

  @override
  String bizRejectedWhy(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get bizEdit => 'Edit';

  @override
  String get bizHide => 'Hide';

  @override
  String get bizUnhide => 'Show';

  @override
  String get bizDelete => 'Delete';

  @override
  String get bizDeleteConfirm => 'Delete this listing?';

  @override
  String bizVisits(int n) {
    return '$n visits';
  }

  @override
  String get bizMineEmpty => 'You have no listings yet.';

  @override
  String get bizReportTitle => 'Report this listing';

  @override
  String get bizReasonScam => 'Scam';

  @override
  String get bizReasonOffensive => 'Offensive';

  @override
  String get bizReasonWrongLink => 'Wrong or broken link';

  @override
  String get bizReasonNotBusiness => 'Not a business';

  @override
  String get bizReasonOther => 'Other';

  @override
  String get bizReportDetail => 'Details (optional)';

  @override
  String get bizReportSend => 'Send report';

  @override
  String get bizReportSent => 'Thanks. Staff will look at it.';

  @override
  String get bizModTitle => 'Review listings';

  @override
  String get bizModEmpty => 'Nothing to review.';

  @override
  String get bizApprove => 'Approve';

  @override
  String get bizReject => 'Reject';

  @override
  String get bizHold => 'Hold';

  @override
  String get bizCheckLink => 'Check link';

  @override
  String get bizRejectReason => 'Reason (shown to the owner)';

  @override
  String bizOwnerBy(String name) {
    return 'By $name';
  }

  @override
  String bizReportCount(int n) {
    return '$n reports';
  }

  @override
  String get bizFlagged => 'Reported';

  @override
  String get bizCatTitle => 'Business categories';

  @override
  String get bizCatAdd => 'Add a category';

  @override
  String get bizCatName => 'Category name';

  @override
  String get bizCatRename => 'Rename';

  @override
  String get bizCatDisable => 'Disable';

  @override
  String get bizCatEnable => 'Enable';

  @override
  String get bizCatDelete => 'Delete';

  @override
  String get bizCatUp => 'Move up';

  @override
  String get bizCatDown => 'Move down';

  @override
  String get bizCatDisabled => 'Disabled';

  @override
  String get bizIssueCategory => 'Choose a category.';

  @override
  String get bizIssueName => 'The name must be 2 to 120 characters.';

  @override
  String get bizIssueShort =>
      'The short description must be 10 to 280 characters.';

  @override
  String get bizIssueDetails =>
      'The details are too long (2000 characters at most).';

  @override
  String get bizIssueLink =>
      'The link must start with https:// and be the real address of a website or page (no short links, no IP addresses).';

  @override
  String get bizIssueCity => 'The city is too long.';

  @override
  String get bizIssueEmail => 'That email does not look right.';

  @override
  String get bizIssuePhone => 'That phone number does not look right.';

  @override
  String get bizIssueContact => 'Add an email or a phone number to show.';

  @override
  String get bizErrNotAllowed => 'You cannot do that.';

  @override
  String get bizErrNotFound => 'This listing is gone.';

  @override
  String get bizErrLimit =>
      'You reached a limit: 3 listings, and 5 new ones a day.';

  @override
  String get bizErrNetwork => 'No connection. Try again.';

  @override
  String get bizErrUnknown => 'Something went wrong.';

  @override
  String get bizErrLogo => 'The logo must be a PNG or JPG up to 2 MB.';

  @override
  String get bizErrDuplicate => 'You already reported this listing.';

  @override
  String get bizErrInUse => 'A category with listings can only be disabled.';

  @override
  String get bizErrReason => 'Please write a reason (at least 3 characters).';

  @override
  String get bizErrInvalid => 'Please check the form.';

  @override
  String get hubBusiness => 'Business';

  @override
  String get hubBusinessSub => 'Businesses run by members';

  @override
  String get hubBizReview => 'Review business listings';

  @override
  String get hubBizCats => 'Business categories';

  @override
  String get bizClose => 'Close';

  @override
  String get bizMore => 'Show more';

  @override
  String get hubClasses => 'Classes';

  @override
  String get hubClassesSub => 'Join a class or teach one';

  @override
  String get hubTeacherReview => 'Review teacher requests';

  @override
  String get clsTitle => 'Classes';

  @override
  String get clsJoin => 'Join a class';

  @override
  String get clsTeaching => 'Teaching';

  @override
  String get clsEnrolled => 'Enrolled';

  @override
  String get clsCreate => 'Create class';

  @override
  String get clsEmptyEnrolled => 'You have not joined a class yet.';

  @override
  String get clsEmptyEnrolledMsg =>
      'Ask your teacher for the 8-character code.';

  @override
  String get clsEmptyTeaching => 'You are not teaching a class.';

  @override
  String get clsCodeHint => '8-character code';

  @override
  String get clsJoinBtn => 'Join';

  @override
  String get clsJoined => 'You joined the class.';

  @override
  String get clsErrInvalidCode =>
      'That code did not work. Check it and try again.';

  @override
  String get clsErrTooMany => 'Too many wrong codes. Try again in an hour.';

  @override
  String get clsErrNotAllowed => 'You are not allowed to do that.';

  @override
  String get clsErrNotFound => 'This class was not found.';

  @override
  String get clsErrArchived => 'This class is archived and read-only.';

  @override
  String get clsErrNetwork => 'No connection. Try again.';

  @override
  String get clsErrUnknown => 'Something went wrong.';

  @override
  String get clsErrInvalid => 'Please check what you entered.';

  @override
  String get clsErrLink => 'Use a link that starts with https://';

  @override
  String get clsErrFile =>
      'This file cannot be used. Please choose another file.';

  @override
  String get clsErrAlreadyRequested => 'You already have a request waiting.';

  @override
  String get clsErrReason => 'Give a reason of at least 3 characters.';

  @override
  String get clsCourseCode => 'Course code (for example CSE111)';

  @override
  String get clsCourseTitle => 'Course title';

  @override
  String get clsSection => 'Section';

  @override
  String get clsTerm => 'Term (for example Spring 2027)';

  @override
  String get clsTabAnnouncements => 'Announcements';

  @override
  String get clsTabMaterials => 'Materials';

  @override
  String get clsTabPeople => 'People';

  @override
  String get clsNoAnnouncements => 'No announcements yet.';

  @override
  String get clsNoMaterials => 'No materials yet.';

  @override
  String get clsPost => 'Post';

  @override
  String get clsNewAnnouncement => 'New announcement';

  @override
  String get clsAnnTitle => 'Title';

  @override
  String get clsAnnBody => 'Message';

  @override
  String get clsPinned => 'Pin to top';

  @override
  String get clsAddMaterial => 'Add material';

  @override
  String get clsMatTitle => 'Title';

  @override
  String get clsMatKindFile => 'File';

  @override
  String get clsMatKindLink => 'Link';

  @override
  String get clsMatKindText => 'Text';

  @override
  String get clsMatLink => 'Link (https)';

  @override
  String get clsMatText => 'Text';

  @override
  String get clsMatTopic => 'Topic (optional)';

  @override
  String get clsMatPublish => 'Publish now';

  @override
  String get clsPickFile => 'Choose a file';

  @override
  String get clsPublish => 'Publish';

  @override
  String get clsUnpublish => 'Hide';

  @override
  String get clsDraft => 'Draft';

  @override
  String get clsOpen => 'Open';

  @override
  String get clsDelete => 'Delete';

  @override
  String clsJoinCodeLabel(String code) {
    return 'Join code: $code';
  }

  @override
  String get clsJoinOn => 'Students can join with the code';

  @override
  String get clsResetCode => 'New code';

  @override
  String get clsArchive => 'Archive class';

  @override
  String get clsArchiveBody => 'An archived class becomes read-only.';

  @override
  String get clsLeave => 'Leave class';

  @override
  String get clsLeaveBody => 'You can join again with the code.';

  @override
  String get clsRemove => 'Remove';

  @override
  String clsRemoveBody(String name) {
    return 'Remove $name from the class?';
  }

  @override
  String get clsRoleTeacher => 'Teacher';

  @override
  String get clsRoleTa => 'Teaching assistant';

  @override
  String get clsRoleStudent => 'Student';

  @override
  String get clsArchivedBanner => 'Archived: read-only';

  @override
  String clsUnread(int n) {
    return '$n new';
  }

  @override
  String clsTeacherLine(String name) {
    return 'Teacher: $name';
  }

  @override
  String get clsRequestTeacher => 'Become a teacher';

  @override
  String get clsRequestBody =>
      'Staff approve every teacher. Tell us a little about yourself.';

  @override
  String get clsRequestNote => 'Note (optional)';

  @override
  String get clsRequestSend => 'Send request';

  @override
  String get clsRequestPending => 'Your request is waiting for staff.';

  @override
  String get clsRequestApproved => 'Approved. You can create classes.';

  @override
  String clsRequestRejected(String reason) {
    return 'Not approved: $reason';
  }

  @override
  String get clsStaffTitle => 'Teacher requests';

  @override
  String get clsApprove => 'Approve';

  @override
  String get clsReject => 'Reject';

  @override
  String get clsRejectReason => 'Reason';

  @override
  String get clsNoRequests => 'No requests waiting.';

  @override
  String get clsCancel => 'Cancel';

  @override
  String get clsYes => 'Yes';

  @override
  String get clsClose => 'Close';

  @override
  String get clsTabAssignments => 'Assignments';

  @override
  String get clsTabExams => 'Exams';

  @override
  String get asgNew => 'New assignment';

  @override
  String get asgEdit => 'Edit assignment';

  @override
  String get asgEmpty => 'No assignments yet.';

  @override
  String get asgDraftTag => 'Draft';

  @override
  String get asgClosedTag => 'Closed';

  @override
  String asgDue(String when) {
    return 'Due $when';
  }

  @override
  String asgPointsOf(String n) {
    return '$n points';
  }

  @override
  String get asgInstructions => 'Instructions';

  @override
  String get asgRubric => 'Rubric';

  @override
  String get asgAddRubric => 'Add a rubric line';

  @override
  String get asgRubricLabel => 'Line';

  @override
  String get asgRubricPoints => 'Points';

  @override
  String asgRubricTotal(String t, String m) {
    return 'Rubric total $t of $m';
  }

  @override
  String get asgFieldTitle => 'Title';

  @override
  String get asgFieldInstr => 'Instructions';

  @override
  String get asgFieldMax => 'Maximum points';

  @override
  String get asgFieldDue => 'Due date and time';

  @override
  String get asgPickDate => 'Pick date and time';

  @override
  String get asgAllowLate => 'Allow late work';

  @override
  String get asgPenalty => 'Late penalty (percent)';

  @override
  String get asgResubmit => 'Allow resubmitting';

  @override
  String get asgKindText => 'Text answer';

  @override
  String get asgKindFile => 'File upload';

  @override
  String get asgKindBoth => 'Text or file';

  @override
  String get asgSave => 'Save';

  @override
  String get asgPublish => 'Publish';

  @override
  String get asgClose => 'Close';

  @override
  String get asgDelete => 'Delete';

  @override
  String get asgSubmit => 'Submit';

  @override
  String get asgYourAnswer => 'Your answer';

  @override
  String get asgAddFile => 'Add a file';

  @override
  String get asgFilesHint =>
      'Up to 5 files (PDF, DOCX, images, zip), 20 MB each';

  @override
  String asgReceipt(String time, int v) {
    return 'Submitted at $time, version $v';
  }

  @override
  String asgReceiptLate(String time, int v) {
    return 'Submitted late at $time, version $v';
  }

  @override
  String asgTimeLeft(String t) {
    return 'Time left: $t';
  }

  @override
  String get asgPastDue => 'The deadline has passed';

  @override
  String get asgClosedMsg => 'This assignment is closed.';

  @override
  String get asgGradeHidden =>
      'Your grade appears here when your teacher publishes it.';

  @override
  String asgGradeLine(String points, String max) {
    return 'Grade: $points of $max';
  }

  @override
  String get asgFeedback => 'Feedback';

  @override
  String asgReturned(String note) {
    return 'Your teacher asked you to redo this: $note';
  }

  @override
  String get asgGradingTitle => 'Grading';

  @override
  String get asgNoSubmission => 'No submission';

  @override
  String get asgPointsField => 'Points';

  @override
  String get asgSaveGrade => 'Save grade';

  @override
  String get asgApplyPenalty => 'Apply the late penalty';

  @override
  String get asgReturn => 'Ask for a redo';

  @override
  String get asgPublishGrades => 'Publish all grades';

  @override
  String asgPublishedCount(int n) {
    return 'Grades published: $n';
  }

  @override
  String get asgPrev => 'Previous';

  @override
  String get asgNext => 'Next';

  @override
  String get asgSaved => 'Saved';

  @override
  String get asgStatusMissing => 'Missing';

  @override
  String get asgStatusSubmitted => 'Submitted';

  @override
  String get asgStatusLate => 'Late';

  @override
  String get asgStatusReturned => 'Returned';

  @override
  String get asgGraded => 'Graded';

  @override
  String get asgScanPending => 'Waiting for the file scan';

  @override
  String get asgErrClosed => 'This assignment is closed.';

  @override
  String get asgErrLate => 'The deadline passed and late work is not allowed.';

  @override
  String get asgErrFile =>
      'A file was rejected. Use PDF, DOCX, image or zip, up to 20 MB.';

  @override
  String get asgErrAlready => 'You already submitted this.';

  @override
  String get asgErrSubmission =>
      'Add your answer or file as the assignment asks.';

  @override
  String get asgErrPoints => 'Points must be a number from 0 to the maximum.';

  @override
  String get asgErrRubric =>
      'The rubric lines must add up to the maximum points.';

  @override
  String get asgErrDue => 'Choose a due date in the future.';

  @override
  String get asgErrTitle => 'Add a title.';

  @override
  String get asgErrMax => 'Maximum points must be above 0.';

  @override
  String get asgErrDate => 'Choose a date in the future.';

  @override
  String get asgErrDuration => 'Duration must be 5 to 600 minutes.';

  @override
  String get asgErrGeneric => 'Please check what you entered.';

  @override
  String get examNew => 'New exam';

  @override
  String get examEdit => 'Edit exam';

  @override
  String get examEmpty => 'No exams yet.';

  @override
  String get examKindMidterm => 'Midterm';

  @override
  String get examKindFinal => 'Final';

  @override
  String get examKindQuiz => 'Quiz';

  @override
  String get examKindViva => 'Viva';

  @override
  String get examRoom => 'Room';

  @override
  String get examDuration => 'Duration (minutes)';

  @override
  String get examWhen => 'Date and time';

  @override
  String get examScores => 'Enter scores';

  @override
  String get examPublish => 'Publish scores';

  @override
  String get examScoresPublished => 'Scores published';

  @override
  String examScoreOf(String max) {
    return 'Score (max $max)';
  }

  @override
  String get gbTitle => 'Gradebook';

  @override
  String get gbExport => 'Export CSV';

  @override
  String gbClassAverage(String avg) {
    return 'Class average $avg';
  }

  @override
  String get gbNoGrade => 'Not published yet';

  @override
  String get gbStudent => 'Student';

  @override
  String get upTitle => 'Upcoming';

  @override
  String get upEmpty => 'Nothing due in the next 30 days.';

  @override
  String get upDone => 'Done';

  @override
  String get upExam => 'Exam';

  @override
  String get upAssignment => 'Assignment';

  @override
  String get hubUpcoming => 'Upcoming';

  @override
  String get hubUpcomingSub => 'Due dates and exams';

  @override
  String get clsLessons => 'Lessons';

  @override
  String get clsQuizzes => 'Quizzes';

  @override
  String get clsQuestionBank => 'Question bank';

  @override
  String get lzTitle => 'Lessons';

  @override
  String get lzEmpty => 'No lessons yet.';

  @override
  String get lzAddModule => 'Add module';

  @override
  String get lzModuleName => 'Module name';

  @override
  String get lzAddLesson => 'Add lesson';

  @override
  String get lzLessonTitle => 'Lesson title';

  @override
  String get lzKindText => 'Text';

  @override
  String get lzKindLink => 'Link';

  @override
  String get lzBody => 'Lesson text';

  @override
  String get lzUrl => 'Link (https://...)';

  @override
  String get lzPublish => 'Publish';

  @override
  String get lzUnpublish => 'Hide';

  @override
  String get lzDraft => 'Draft';

  @override
  String get lzMarkDone => 'Mark as done';

  @override
  String get lzOpenLink => 'Open link';

  @override
  String get lzDeleteModule => 'Delete module';

  @override
  String lzProgress(String done, String total) {
    return '$done of $total lessons done';
  }

  @override
  String qzProgress(String done, String total) {
    return '$done of $total quizzes done';
  }

  @override
  String get qzTitle => 'Quizzes';

  @override
  String get qzEmpty => 'No quizzes yet.';

  @override
  String get qzNew => 'New quiz';

  @override
  String get qzFieldTitle => 'Title';

  @override
  String get qzFieldInstr => 'Instructions';

  @override
  String get qzDuration => 'Minutes allowed';

  @override
  String get qzOpens => 'Opens';

  @override
  String get qzCloses => 'Closes';

  @override
  String get qzAttemptsField => 'Attempts allowed';

  @override
  String get qzShowAnswers => 'Show correct answers after the quiz closes';

  @override
  String get qzPick => 'Questions in this quiz';

  @override
  String get qzPointsEach => 'Points';

  @override
  String get qzSaveDraft => 'Save as draft';

  @override
  String get qzSavePublish => 'Save and publish';

  @override
  String get qzPublish => 'Publish quiz';

  @override
  String get qzClose => 'Close quiz';

  @override
  String get qzDelete => 'Delete quiz';

  @override
  String get qzStatusDraft => 'Draft';

  @override
  String get qzStatusPublished => 'Open';

  @override
  String get qzStatusClosed => 'Closed';

  @override
  String get qzStart => 'Start quiz';

  @override
  String get qzResume => 'Continue attempt';

  @override
  String get qzNotOpenYet => 'Not open now';

  @override
  String qzOpensAt(String when) {
    return 'Opens $when';
  }

  @override
  String qzClosesAt(String when) {
    return 'Closes $when';
  }

  @override
  String qzMinutes(String n) {
    return '$n minutes';
  }

  @override
  String qzAttemptLine(String n) {
    return 'Attempt $n';
  }

  @override
  String qzScore(String a, String b) {
    return '$a / $b';
  }

  @override
  String get qzPending => 'Waiting for your teacher';

  @override
  String get qzInProgress => 'In progress';

  @override
  String get qzReview => 'Review';

  @override
  String qzTimeLeft(String t) {
    return 'Time left: $t';
  }

  @override
  String get qzSubmit => 'Submit quiz';

  @override
  String get qzSubmitConfirm =>
      'Submit now? You cannot change your answers afterwards.';

  @override
  String get qzSubmitted => 'Submitted';

  @override
  String get qzSaveFailed =>
      'The last answer could not be saved. Check your connection.';

  @override
  String get qzTimeUp => 'Time is up. Your saved answers were submitted.';

  @override
  String get qzResultHidden =>
      'Your result will show when your teacher publishes it.';

  @override
  String get qzTrue => 'True';

  @override
  String get qzFalse => 'False';

  @override
  String get qzYourAnswer => 'Your answer';

  @override
  String get qzCorrectAnswer => 'Correct answer';

  @override
  String get qzNeedsGrading => 'Needs grading';

  @override
  String get qzSavePoints => 'Save points';

  @override
  String get qzPoints => 'Points';

  @override
  String get qzFeedback => 'Feedback';

  @override
  String get qzPublishResults => 'Publish results';

  @override
  String qzPublishedN(String n) {
    return 'Results published to $n students';
  }

  @override
  String get qzAttemptsList => 'Attempts';

  @override
  String get qzNoAttempts => 'No attempts yet.';

  @override
  String get qzBankEmpty => 'No questions yet.';

  @override
  String get qzAddQuestion => 'Add question';

  @override
  String get qzQKind => 'Type';

  @override
  String get qzKindMcq => 'Multiple choice';

  @override
  String get qzKindTf => 'True or false';

  @override
  String get qzKindShort => 'Short answer';

  @override
  String get qzPrompt => 'Question';

  @override
  String qzOption(String n) {
    return 'Option $n';
  }

  @override
  String get qzAddOption => 'Add option';

  @override
  String get qzModelAnswer => 'Model answer (only you see it)';

  @override
  String get qzExplanation => 'Explanation (shown after the quiz, if allowed)';

  @override
  String get qzErrNotOpen => 'This quiz is not open right now.';

  @override
  String get qzErrAttempts => 'You have used all your attempts.';

  @override
  String get qzErrInUse =>
      'This cannot change because students already answered.';

  @override
  String get qzErrNotPublished => 'The result is not published yet.';

  @override
  String get qzErrOptions => 'Give 2 to 6 options, none empty.';

  @override
  String get qzErrCorrect => 'Choose the correct answer.';

  @override
  String get qzErrPrompt => 'Write the question.';

  @override
  String get qzErrWindow =>
      'The closing time must be after the opening time, and in the future.';

  @override
  String get qzErrItems =>
      'Pick at least one question and give each some points.';

  @override
  String get qzErrLink => 'The link must start with https://';

  @override
  String get upQuiz => 'Quiz';

  @override
  String get clsAiHelp => 'AI help';

  @override
  String get clsStudy => 'Study helper';

  @override
  String get consentAiGradingTitle => 'AI drafts for teachers';

  @override
  String get consentAiGradingDesc =>
      'Lets an AI model read students\' answers (without names) to suggest grades and quiz questions. You always decide.';

  @override
  String get aiTitle => 'AI help for this class';

  @override
  String get aiIntro =>
      'All three are off until you turn them on. The AI only writes drafts. You accept or reject each one.';

  @override
  String get aiGrading => 'Grade drafts';

  @override
  String get aiGradingDesc =>
      'Suggests points and feedback for a text answer. Names are never sent.';

  @override
  String get aiQuizOpt => 'Question drafts';

  @override
  String get aiQuizDesc =>
      'Drafts quiz questions. Nothing is added until you approve it.';

  @override
  String get aiStudyOpt => 'Study helper for students';

  @override
  String get aiStudyDesc =>
      'Students can ask about this class\'s published notes and lessons.';

  @override
  String get aiNeedConsent =>
      'You need to give the \"AI drafts for teachers\" consent first.';

  @override
  String get aiOpenPrivacy => 'Open privacy settings';

  @override
  String aiUsageLine(String kind, String used, String limit) {
    return '$kind: $used of $limit used today';
  }

  @override
  String get aiKindGrade => 'Grade drafts';

  @override
  String get aiKindQuiz => 'Question drafts';

  @override
  String get aiKindStudy => 'Study questions';

  @override
  String get aiDraftBanner => 'AI draft. It is only a suggestion. You decide.';

  @override
  String get aiRequestDraft => 'Ask AI for a draft';

  @override
  String get aiWaiting => 'The AI is working. This can take a minute.';

  @override
  String get aiRefresh => 'Check again';

  @override
  String get aiAccept => 'Use this grade';

  @override
  String get aiReject => 'Discard draft';

  @override
  String get aiFailed =>
      'The AI could not make a draft. Please grade it yourself.';

  @override
  String get aiFlagInjection =>
      'This answer contains text that tries to give orders to the AI. Read it carefully.';

  @override
  String get aiFlagClamped =>
      'The AI\'s points were out of range and were corrected.';

  @override
  String get aiAcceptedNote =>
      'Saved as an unpublished grade. Students see it only after you publish.';

  @override
  String get aiDraftWithAi => 'Draft with AI';

  @override
  String get aiTopic => 'Topic';

  @override
  String get aiCount => 'How many questions (1 to 10)';

  @override
  String get aiKindMixed => 'Mixed';

  @override
  String get aiRequest => 'Ask';

  @override
  String get aiQuizDraftTitle => 'Question drafts';

  @override
  String get aiApprove => 'Add to question bank';

  @override
  String get aiApproved => 'Added';

  @override
  String get aiDiscardAll => 'Discard all';

  @override
  String get aiDraftsNote =>
      'Nothing is added until you approve a question. Check each answer yourself.';

  @override
  String get aiStudyTitle => 'Study helper';

  @override
  String get aiStudyNote =>
      'Answers come only from this class\'s notes and lessons. They can be wrong. Check with your teacher.';

  @override
  String get aiStudyOff => 'Your teacher has not turned this on for the class.';

  @override
  String get aiYourQuestion => 'Your question';

  @override
  String get aiAsk => 'Ask';

  @override
  String get aiSources => 'Sources';

  @override
  String get aiNoAsks => 'No questions yet.';

  @override
  String get aiErrDisabled => 'AI help is turned off for this class.';

  @override
  String get aiErrConsent =>
      'This needs your consent in Privacy settings first.';

  @override
  String get aiErrLimit => 'You have used today\'s limit. Try again tomorrow.';

  @override
  String get aiErrAlready => 'There is already a draft waiting for this.';

  @override
  String get aiErrTopic => 'Write a topic of 3 to 300 characters.';

  @override
  String get aiErrCount => 'Choose 1 to 10 questions.';

  @override
  String get aiErrQuestion => 'Write a question of 3 to 500 characters.';

  @override
  String get attTitle => 'Attendance';

  @override
  String get attSessionTitle => 'Session title (for example \"Week 3\")';

  @override
  String get attMinutes => 'Minutes open (1 to 120)';

  @override
  String get attOpen => 'Open attendance';

  @override
  String get attClose => 'Close now';

  @override
  String get attCodeIs => 'Tell the class this code:';

  @override
  String attCounts(String n, String total) {
    return '$n of $total marked';
  }

  @override
  String attSummaryLine(String p, String l, String e, String a) {
    return 'Present $p, late $l, excused $e, absent $a';
  }

  @override
  String get attPresent => 'Present';

  @override
  String get attLate => 'Late';

  @override
  String get attExcused => 'Excused';

  @override
  String get attAbsent => 'Absent';

  @override
  String get attPending => 'Not yet';

  @override
  String get attEnterCode => 'Code from your teacher';

  @override
  String get attMarkMe => 'Mark me present';

  @override
  String get attMarkedDone => 'You are marked present.';

  @override
  String get attNone => 'No sessions yet.';

  @override
  String get attErrCode => 'That code is not right.';

  @override
  String get attErrOpen => 'A session is already open.';

  @override
  String get attErrMinutes => 'Choose 1 to 120 minutes.';

  @override
  String get progTitle => 'Progress';

  @override
  String get progNote =>
      'Only published grades are counted. Attendance counts closed sessions.';

  @override
  String progAssignments(String n, String total) {
    return 'Assignments handed in: $n of $total';
  }

  @override
  String get progNoGrades => 'No published grades yet.';

  @override
  String progAverage(String pct) {
    return 'Average of published grades: $pct%';
  }

  @override
  String get progNoSessions => 'No attendance sessions yet.';

  @override
  String progAttendance(String n, String total, String pct) {
    return 'Attendance: $n of $total ($pct%)';
  }

  @override
  String progLessons(String n, String total) {
    return 'Lessons done: $n of $total';
  }

  @override
  String get eotTitle => 'End of term';

  @override
  String get eotBody =>
      'This archives the class and stops its reminders. Nothing is deleted.';

  @override
  String get hubClassroomCounts => 'Classroom numbers';

  @override
  String get scTitle => 'Classroom numbers';

  @override
  String get scNote =>
      'Counts only. No names and no grades. A number under 5 is hidden.';

  @override
  String get scFewer => 'fewer than 5';

  @override
  String get scClassesActive => 'Active classes';

  @override
  String get scClassesArchived => 'Archived classes';

  @override
  String get scStudents => 'Students in classes';

  @override
  String get scTeachers => 'Teachers';

  @override
  String get scAssignments => 'Published assignments';

  @override
  String get scQuizzes => 'Published quizzes';

  @override
  String get scSessions => 'Attendance sessions';

  @override
  String get homeBrand => 'OCSAR · BRAC University';

  @override
  String get homeNavAbout => 'About us';

  @override
  String get homeNavFaq => 'Questions';

  @override
  String get homeNotices => 'Notice';

  @override
  String get homeNews => 'News';

  @override
  String get homeKicker => 'OCSAR · BRAC UNIVERSITY';

  @override
  String get homeTitleStart => 'Keep your ';

  @override
  String get homeTitleStrong => 'BRACU connection';

  @override
  String get homeTitleEnd => ' alive.';

  @override
  String get homeIAmAlumni => 'I am an alumnus';

  @override
  String get homeIAmStudent => 'I am a student';

  @override
  String get homeIntroAlumni =>
      'We welcome all BRAC University alumni to reconnect with the university. Log in and complete your alumni profile to keep your information updated and stay connected with the BRACU alumni community.';

  @override
  String get homeIntroStudent =>
      'Get ready for the world of work you are about to enter. Create your account and stay connected with the BRACU community from your student days onward.';

  @override
  String get homeCtaAlumni => 'Complete your alumni profile';

  @override
  String get homeCtaStudent => 'Create your student account';

  @override
  String get homePosterTitle => 'ACTIVATE YOUR BRACU PROFILE TODAY!';

  @override
  String get homePosterSub => 'Stay connected with your university.';

  @override
  String get homeEventKicker => 'READY FOR SILVER JUBILEE';

  @override
  String get homeEventTitle => 'RS Alumni Picnic 2027';

  @override
  String get homeEventSub => 'Let\'s relive the memories once again';

  @override
  String get homeEventToday => 'It is today!';

  @override
  String homeEventDays(String days) {
    return 'Days to go: $days';
  }

  @override
  String get homeEventDetails => 'Event details';

  @override
  String get homeEventBody =>
      'Friday, 8 January 2027, 8:30 AM to 5:30 PM\nResidential Campus, Savar\nOpen to all departments, 1st to 18th Convocation attendees';

  @override
  String get homeAboutTitle =>
      'OCSAR helps students move into their professional life';

  @override
  String get homeAboutBody =>
      'Our objective is to prepare graduates well for the world of work they are about to enter. We are there to help whether you need to write a CV, structure a cover letter, win an internship, improve your interview technique, or gain the confidence to show your strengths to recruiters.';

  @override
  String get homeJourneyTitle => 'Your journey with us';

  @override
  String get homeStep1 => 'Join';

  @override
  String get homeStep1Body =>
      'Create an account with your BRAC University email.';

  @override
  String get homeStep2 => 'Verify';

  @override
  String get homeStep2Body =>
      'We check that you belong to the BRACU family, so everyone knows the community is real.';

  @override
  String get homeStep3 => 'Connect';

  @override
  String get homeStep3Body =>
      'Get back in touch with your university and the people who studied here.';

  @override
  String get homeStep4 => 'Give back';

  @override
  String get homeStep4Body =>
      'Share your time and experience with the students coming after you.';

  @override
  String get homeFaqTitle => 'Common questions';

  @override
  String get homeFaq1Q => 'Who can join?';

  @override
  String get homeFaq1A => 'BRAC University students, alumni and OCSAR staff.';

  @override
  String get homeFaq2Q => 'Does it cost anything?';

  @override
  String get homeFaq2A => 'No. There are no payments in this app.';

  @override
  String get homeFaq3Q => 'Who can see my information?';

  @override
  String get homeFaq3A =>
      'You choose what other members can see, and you can change it at any time in your privacy settings.';

  @override
  String get homeFooter =>
      'Office of Career Services & Alumni Relations, BRAC University. Pilot version.';

  @override
  String get routerTitle => 'Ask alumni directly';

  @override
  String get routerIntro =>
      'The app picks up to 3 alumni whose skills fit your question and asks them to answer. Your name is not shown if you posted anonymously.';

  @override
  String get routerSend => 'Send to alumni';

  @override
  String routerLeft(String n) {
    return 'Questions you can still send this week: $n';
  }

  @override
  String get routerQueued =>
      'Looking for the right people. This can take a minute.';

  @override
  String routerWaiting(String n) {
    return 'Sent. Alumni still to reply: $n';
  }

  @override
  String routerAccepted(String n) {
    return 'Alumni who agreed to answer: $n';
  }

  @override
  String get routerNoMatch =>
      'No one is free right now. Your question stays in the forum.';

  @override
  String get routerFailed =>
      'Something went wrong while looking. Your question stays in the forum.';

  @override
  String get routerRefresh => 'Check again';

  @override
  String get routerOpenPrivacy => 'Open privacy settings';

  @override
  String get routerInboxTitle => 'Questions for you';

  @override
  String get routerInboxSub => 'Students who need your advice';

  @override
  String get routerMentoring => 'Send me student questions';

  @override
  String get routerMentoringSub =>
      'Matched to your skills and work. AI is used to match.';

  @override
  String get routerPause => 'Pause for now';

  @override
  String routerWeekly(String n) {
    return 'At most $n questions a week';
  }

  @override
  String get routerNeedConsent =>
      'Give the AI processing consent to receive questions.';

  @override
  String get routerEmpty => 'No questions yet.';

  @override
  String routerHoursLeft(String n) {
    return 'Hours left to reply: $n';
  }

  @override
  String get routerYouAccepted => 'You agreed to answer.';

  @override
  String get routerYouDeclined => 'You said no.';

  @override
  String get routerExpired => 'This offer has expired.';

  @override
  String get routerAccept => 'I will answer';

  @override
  String get routerDecline => 'Not me';

  @override
  String get routerRead => 'Open question';

  @override
  String get routerErrNotAllowed => 'You are not allowed to do that.';

  @override
  String get routerErrConsent =>
      'This needs your AI processing consent in Privacy settings.';

  @override
  String get routerErrLimit =>
      'You have used this week\'s limit. Try again later.';

  @override
  String get routerErrAlready => 'This question was already sent.';

  @override
  String get routerErrNotOpen => 'This offer is no longer open.';

  @override
  String get routerErrNetwork => 'No connection. Check your internet.';

  @override
  String get routerErrUnknown => 'Something went wrong. Try again.';

  @override
  String hubxMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String hubxAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String hubxEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get hubxAll => 'All';

  @override
  String get hubxCareer => 'Career';

  @override
  String get hubxLearning => 'Learning';

  @override
  String get hubxCommunity => 'Community';

  @override
  String get hubxAccount => 'My account';

  @override
  String get hubxStaff => 'Staff';

  @override
  String get hubxSearch => 'Search, for example \"class\" or \"job\"';

  @override
  String get hubxNothing => 'Nothing matches. Try another word.';

  @override
  String get hubxPin => 'Pin to the top';

  @override
  String get hubxUnpin => 'Unpin';

  @override
  String hubxSteps(String done) {
    return 'Next steps: $done of 2 done';
  }

  @override
  String get hubxStepProfile => 'Complete your profile';

  @override
  String get hubxStepVerify => 'Get verified';

  @override
  String get hubxStepAsk => 'Ask the community a question';

  @override
  String get hubMentors => 'Find a mentor';

  @override
  String get hubMentorsSub =>
      'Tell us your goal; we suggest alumni who can help';

  @override
  String get mnTitle => 'Mentors';

  @override
  String get mnGoalsTitle => 'Your goals';

  @override
  String get mnAddGoal => 'Add a goal';

  @override
  String get mnGoalHint => 'What do you want to achieve?';

  @override
  String get mnGoalType => 'Type';

  @override
  String get mnTypeMsAbroad => 'Master\'s abroad';

  @override
  String get mnTypeSoftwareJob => 'Software job';

  @override
  String get mnTypeResearch => 'Research';

  @override
  String get mnTypeFintech => 'Fintech';

  @override
  String get mnTypeStartup => 'Startup';

  @override
  String get mnTypeOther => 'Other';

  @override
  String get mnGoalDate => 'Target date (optional)';

  @override
  String get mnSave => 'Save';

  @override
  String get mnCancel => 'Cancel';

  @override
  String get mnRemoveGoal => 'Remove this goal';

  @override
  String get mnNoGoals => 'Add a goal to see alumni who can help.';

  @override
  String get mnSuggested => 'Suggested mentors';

  @override
  String get mnNoSuggestions =>
      'No mentor fits this goal yet. Try other words, or check back as more alumni join.';

  @override
  String mnMatch(int n) {
    return '$n% match';
  }

  @override
  String mnBatch(int year) {
    return 'Batch $year';
  }

  @override
  String get mnAsk => 'Ask to mentor me';

  @override
  String mnAskTitle(String name) {
    return 'Ask $name';
  }

  @override
  String get mnMessageHint => 'Say hello and what you hope to learn (optional)';

  @override
  String get mnSend => 'Send request';

  @override
  String get mnRequested => 'Requested';

  @override
  String get mnYourMentor => 'Your mentor';

  @override
  String get mnMyRequests => 'My mentoring requests';

  @override
  String get mnNoRequests => 'No requests yet.';

  @override
  String get mnStatusRequested => 'Waiting';

  @override
  String get mnStatusAccepted => 'Accepted';

  @override
  String get mnStatusDeclined => 'Declined';

  @override
  String get mnStatusCancelled => 'Withdrawn';

  @override
  String get mnStatusEnded => 'Ended';

  @override
  String get mnWithdraw => 'Withdraw';

  @override
  String get mnEnd => 'End mentoring';

  @override
  String get mnMentorTitle => 'Your mentees';

  @override
  String mnSpots(int taken, int max) {
    return '$taken of $max mentee spots used';
  }

  @override
  String get mnMentoringOff =>
      'Mentoring is off. Turn it on so students can find you.';

  @override
  String get mnOpenSettings => 'Open settings';

  @override
  String get mnIncoming => 'Requests for you';

  @override
  String get mnNoIncoming => 'No requests for you yet.';

  @override
  String get mnAccept => 'Accept';

  @override
  String get mnDecline => 'Decline';

  @override
  String mnGoalLabel(String goal) {
    return 'Goal: $goal';
  }

  @override
  String get mnNotForYou => 'Mentor matching is for students and alumni.';

  @override
  String get mnErrFull => 'You have reached your mentee limit.';

  @override
  String get mnErrGoalText => 'Describe your goal in 3 to 255 characters.';

  @override
  String get mnErrGoalDate => 'Pick today or a later date.';

  @override
  String get mnErrLimit =>
      'You can have 3 active goals and 3 open mentors at a time.';

  @override
  String get mnErrDuplicate =>
      'You already have an open request with this mentor.';

  @override
  String get mnErrCandidate => 'This mentor cannot take requests right now.';
}
