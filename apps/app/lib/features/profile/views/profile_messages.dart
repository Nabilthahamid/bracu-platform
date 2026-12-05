import '../../../l10n/app_localizations.dart';
import '../models/profile_models.dart';

String fieldErrorText(AppLocalizations l, ProfileFieldError e) => switch (e) {
  ProfileFieldError.headlineTooLong => l.errHeadlineLong,
  ProfileFieldError.bioTooLong => l.errBioLong,
  ProfileFieldError.urlInvalid => l.errUrlInvalid,
  ProfileFieldError.yearInvalid => l.errYearInvalid,
  ProfileFieldError.yearOrder => l.errYearOrder,
  ProfileFieldError.required => l.errRequired,
};

String visibilityText(AppLocalizations l, ProfileVisibility v) => switch (v) {
  ProfileVisibility.public => l.visibilityPublic,
  ProfileVisibility.bracuOnly => l.visibilityBracuOnly,
  ProfileVisibility.private => l.visibilityPrivate,
};
