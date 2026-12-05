/// What can go wrong with an opportunity or referral call, in terms a screen can show.
/// The repository turns a server error into one of these; controllers keep it in state;
/// views translate it. (The forum has its own error type; no file imports both.)
sealed class OpportunityError implements Exception {
  const OpportunityError();
}

/// The server refused: not a member, not the owner, not staff, or posting is closed to this role.
class NotAllowed extends OpportunityError {
  const NotAllowed();
}

/// The input was rejected. [reason] is the server's key, such as `title`, `link`, `email`,
/// `resume`, `candidate`, `duplicate` or `transition`.
class Invalid extends OpportunityError {
  const Invalid([this.reason = '']);
  final String reason;
}

/// A limit was reached: 5 posts a day, or 3 open referral requests.
class LimitReached extends OpportunityError {
  const LimitReached();
}

/// The post or request is gone, hidden, or not yours to see.
class NotFound extends OpportunityError {
  const NotFound();
}

/// No connection to the server.
class Network extends OpportunityError {
  const Network();
}

/// Anything else. The detail is for logs only and never shown.
class Unknown extends OpportunityError {
  const Unknown([this.detail]);
  final String? detail;
}
