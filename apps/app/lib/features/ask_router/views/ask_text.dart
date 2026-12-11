import '../../../l10n/app_localizations.dart';
import '../models/ask_models.dart';

String askErrorText(AppLocalizations l, AskError e) => switch (e) {
  AskError.notAllowed => l.routerErrNotAllowed,
  AskError.consentRequired => l.routerErrConsent,
  AskError.weeklyLimit => l.routerErrLimit,
  AskError.alreadyAsked => l.routerErrAlready,
  AskError.notOpen => l.routerErrNotOpen,
  AskError.network => l.routerErrNetwork,
  AskError.unknown => l.routerErrUnknown,
};
