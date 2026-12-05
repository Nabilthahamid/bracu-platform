/// What can go wrong with a forum call, in terms a screen can show. The repository turns a
/// server error into one of these; controllers keep it in state; views translate it.
sealed class ForumError implements Exception {
  const ForumError();
}

/// A daily limit was reached (10 questions, 30 answers, 60 comments).
class RateLimited extends ForumError {
  const RateLimited();
}

/// The server refused: not a member, not the owner, or not staff.
class NotAllowed extends ForumError {
  const NotAllowed();
}

/// The post is gone, hidden, or never existed.
class NotFound extends ForumError {
  const NotFound();
}

/// The input was rejected. [reason] is the server's key, such as `title`, `body`, `tags`
/// or `already_reported`.
class Invalid extends ForumError {
  const Invalid([this.reason = '']);
  final String reason;
}

/// No connection to the server.
class NetworkProblem extends ForumError {
  const NetworkProblem();
}

/// Anything else. The raw message is for logs only and is never shown.
class Unknown extends ForumError {
  const Unknown([this.detail]);
  final String? detail;
}
