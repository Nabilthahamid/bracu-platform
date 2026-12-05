import '../../../l10n/app_localizations.dart';
import '../models/auth_models.dart';

String failureText(AppLocalizations l, AuthFailure f) => switch (f) {
  AuthFailure.emailInvalid => l.errEmailInvalid,
  AuthFailure.notBracuEmail => l.errNotBracu,
  AuthFailure.passwordWeak => l.errPasswordWeak,
  AuthFailure.nameRequired => l.errNameRequired,
  AuthFailure.invalidCredentials => l.errInvalidCredentials,
  AuthFailure.emailNotConfirmed => l.errEmailNotConfirmed,
  AuthFailure.emailTaken => l.errEmailTaken,
  AuthFailure.network => l.errNetwork,
  AuthFailure.unknown => l.errUnknown,
};

String noticeText(AppLocalizations l, AuthNotice n) => switch (n) {
  AuthNotice.checkEmail => l.checkEmailNotice,
  AuthNotice.resetEmailSent => l.resetEmailSent,
  AuthNotice.passwordUpdated => l.passwordUpdated,
};
