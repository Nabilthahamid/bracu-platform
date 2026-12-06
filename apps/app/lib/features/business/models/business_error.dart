/// What can go wrong with a business-showcase call, in terms a screen can show.
/// The repository turns a server error into one of these; controllers keep it in state;
/// views translate it. (Names carry a Business prefix so they never clash with the
/// opportunity errors when a file imports both.)
sealed class BusinessError implements Exception {
  const BusinessError();
}

/// The server refused: not an active member, not the owner, or not staff.
class BusinessNotAllowed extends BusinessError {
  const BusinessNotAllowed();
}

/// The input was rejected. [field] is the server's key: `name`, `short_description`, `details`,
/// `link`, `logo`, `city`, `email`, `phone`, `contact`, `category`, `reason`, `duplicate`,
/// `in_use`, `action`, `sort`.
class BusinessInvalid extends BusinessError {
  const BusinessInvalid([this.field = '']);
  final String field;
}

/// 3 active listings, or 5 new listings in one day.
class BusinessLimitReached extends BusinessError {
  const BusinessLimitReached();
}

/// The listing is gone, hidden, or not yours to see.
class BusinessNotFound extends BusinessError {
  const BusinessNotFound();
}

/// No connection to the server.
class BusinessNetwork extends BusinessError {
  const BusinessNetwork();
}

/// Anything else. The detail is for logs only and never shown.
class BusinessUnknown extends BusinessError {
  const BusinessUnknown([this.detail]);
  final String? detail;
}
