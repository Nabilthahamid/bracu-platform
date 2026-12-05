import '../../../l10n/app_localizations.dart';
import '../models/field_visibility.dart';
import '../models/language_skill.dart';
import '../models/profile_field_error.dart';
import '../models/skill.dart';

/// Turns a [ProfileFieldError] into text in the person's language.
String profileFieldErrorText(AppLocalizations l, ProfileFieldError e) =>
    switch (e) {
      ProfileFieldError.headlineTooLong => l.pfErrHeadlineLong,
      ProfileFieldError.bioTooLong => l.pfErrBioLong,
      ProfileFieldError.objectiveTooLong => l.pfErrObjectiveLong,
      ProfileFieldError.descriptionTooLong => l.pfErrDescriptionLong,
      ProfileFieldError.urlInvalid => l.pfErrUrl,
      ProfileFieldError.emailInvalid => l.pfErrEmail,
      ProfileFieldError.phoneInvalid => l.pfErrPhone,
      ProfileFieldError.yearInvalid => l.pfErrYear,
      ProfileFieldError.yearOrder => l.pfErrYearOrder,
      ProfileFieldError.dateOrder => l.pfErrDateOrder,
      ProfileFieldError.dobInvalid => l.pfErrDob,
      ProfileFieldError.cgpaInvalid => l.pfErrCgpa,
      ProfileFieldError.required => l.pfErrRequired,
      ProfileFieldError.tooManySkills => l.pfErrTooManySkills,
      ProfileFieldError.fileTypeInvalid => l.pfErrFileType,
      ProfileFieldError.fileTooLarge => l.pfErrFileSize,
    };

String fieldLevelText(AppLocalizations l, FieldLevel v) => switch (v) {
  FieldLevel.public => l.pfLevelPublic,
  FieldLevel.members => l.pfLevelMembers,
  FieldLevel.hidden => l.pfLevelHidden,
};

String skillLevelText(AppLocalizations l, SkillLevel v) => switch (v) {
  SkillLevel.beginner => l.pfSkillBeginner,
  SkillLevel.intermediate => l.pfSkillIntermediate,
  SkillLevel.expert => l.pfSkillExpert,
};

String languageLevelText(AppLocalizations l, LanguageLevel v) => switch (v) {
  LanguageLevel.basic => l.pfLangBasic,
  LanguageLevel.good => l.pfLangGood,
  LanguageLevel.fluent => l.pfLangFluent,
};

String sectionTitle(AppLocalizations l, String code) => switch (code) {
  'personal' => l.pfSecPersonal,
  'contact' => l.pfSecContact,
  'objective' => l.pfSecObjective,
  'education' => l.pfSecEducation,
  'employment' => l.pfSecEmployment,
  'trainings' || 'training' => l.pfSecTraining,
  'skills' => l.pfSecSkills,
  'languages' => l.pfSecLanguages,
  'projects' => l.pfSecProjects,
  'references' => l.pfSecReferences,
  'cv' => l.pfSecCv,
  _ => code,
};
