/// What can go wrong with a classroom call, in terms a screen can show. The repository turns a
/// server error into one of these; controllers keep it in state; views translate it.
/// (Names carry a Class prefix so they never clash with the forum or business errors.)
sealed class ClassError implements Exception {
  const ClassError();
}

/// The server refused: not a member, not the teacher, not staff, or not an approved teacher.
class ClassNotAllowed extends ClassError {
  const ClassNotAllowed();
}

/// The join code did not match an open class.
class ClassInvalidCode extends ClassError {
  const ClassInvalidCode();
}

/// 10 wrong codes in one hour.
class ClassTooManyTries extends ClassError {
  const ClassTooManyTries();
}

/// The class, post or request is gone, or not yours to see.
class ClassNotFound extends ClassError {
  const ClassNotFound();
}

/// The class is archived and read-only.
class ClassArchivedError extends ClassError {
  const ClassArchivedError();
}

/// The input was rejected. [field] is the server key: `title`, `body`, `link`, `file`,
/// `section`, `term`, `course_code`, `course_title`, `reason`, `already_requested` ...
class ClassInvalid extends ClassError {
  const ClassInvalid([this.field = '']);
  final String field;
}

/// No connection to the server.
class ClassNetwork extends ClassError {
  const ClassNetwork();
}

/// Anything else. The detail is for logs only and never shown.
class ClassUnknown extends ClassError {
  const ClassUnknown([this.detail]);
  final String? detail;
}
