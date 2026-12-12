/// What can go wrong with an assignment, exam or gradebook call. The repository turns a server
/// error into one of these; controllers keep it; views translate it.
sealed class AssignmentError implements Exception {
  const AssignmentError();
}

/// The assignment is closed.
class AsgClosed extends AssignmentError {
  const AsgClosed();
}

/// The deadline passed and late work is off.
class AsgLateNotAllowed extends AssignmentError {
  const AsgLateNotAllowed();
}

/// A file is the wrong type, too big, or not yours.
class AsgFileRejected extends AssignmentError {
  const AsgFileRejected();
}

/// The person already submitted (or the work is already graded).
class AsgAlreadySubmitted extends AssignmentError {
  const AsgAlreadySubmitted();
}

/// The server refused: not a member, not the teacher, not staff.
class AsgNotAllowed extends AssignmentError {
  const AsgNotAllowed();
}

class AsgNotFound extends AssignmentError {
  const AsgNotFound();
}

/// The class is archived.
class AsgArchived extends AssignmentError {
  const AsgArchived();
}

/// The input was rejected. [field] is the server key: `title`, `due`, `max_points`, `points`,
/// `rubric`, `submission`, `body`, `date`, `duration` ...
class AsgInvalid extends AssignmentError {
  const AsgInvalid([this.field = '']);
  final String field;
}

class AsgNetwork extends AssignmentError {
  const AsgNetwork();
}

class AsgUnknown extends AssignmentError {
  const AsgUnknown([this.detail]);
  final String? detail;
}

/// A quiz that is not open yet.
class AsgNotOpen extends AssignmentError {
  const AsgNotOpen();
}

/// Every attempt of a quiz has been used.
class AsgAttemptsUsed extends AssignmentError {
  const AsgAttemptsUsed();
}

/// A question or quiz cannot change because answers already exist.
class AsgInUse extends AssignmentError {
  const AsgInUse();
}

/// The attendance code was wrong.
class AsgWrongCode extends AssignmentError {
  const AsgWrongCode();
}

/// A session is already open in this class.
class AsgAlreadyOpen extends AssignmentError {
  const AsgAlreadyOpen();
}

/// AI help is switched off for this class.
class AsgAiDisabled extends AssignmentError {
  const AsgAiDisabled();
}

/// The person has not given the consent this AI feature needs.
class AsgConsentRequired extends AssignmentError {
  const AsgConsentRequired();
}

/// The daily limit for AI requests is used up.
class AsgRateLimited extends AssignmentError {
  const AsgRateLimited();
}

/// There is already an AI draft waiting for this item.
class AsgAlreadyRequested extends AssignmentError {
  const AsgAlreadyRequested();
}

/// A result that the teacher has not published yet.
class AsgNotPublished extends AssignmentError {
  const AsgNotPublished();
}
