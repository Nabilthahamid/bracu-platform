import '../../l10n/app_localizations.dart';
import '../errors.dart';

/// Turns a [DataFailure] into text the person can read, in their language.
String dataFailureText(AppLocalizations l, DataFailure f) => switch (f) {
  DataFailure.permissionDenied => l.errPermission,
  DataFailure.notFound => l.errNotFound,
  DataFailure.invalidInput => l.errInvalidInput,
  DataFailure.network => l.errNetwork,
  DataFailure.unknown => l.errUnknown,
};
