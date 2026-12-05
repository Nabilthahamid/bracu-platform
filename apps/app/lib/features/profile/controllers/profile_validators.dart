import '../models/education.dart';
import '../models/employment.dart';
import '../models/language_skill.dart';
import '../models/profile_field_error.dart';
import '../models/project.dart';
import '../models/reference.dart';
import '../models/training.dart';

/// Pure checks that run before anything is sent. The database enforces the same limits;
/// these give an answer at once and a clear message.

bool isHttpsUrl(String v) {
  final u = Uri.tryParse(v);
  return u != null && u.scheme == 'https' && u.host.contains('.');
}

bool _blank(String? v) => v == null || v.trim().isEmpty;

/// null when empty (the field is optional) or a valid https link.
ProfileFieldError? checkOptionalUrl(String? v) =>
    _blank(v) || isHttpsUrl(v!.trim()) ? null : ProfileFieldError.urlInvalid;

ProfileFieldError? checkYear(int? y, int thisYear, {int maxAhead = 8}) =>
    y == null || (y >= 1950 && y <= thisYear + maxAhead)
    ? null
    : ProfileFieldError.yearInvalid;

ProfileFieldError? validatePersonal({
  String? fullName,
  String? bio,
  DateTime? dateOfBirth,
  required DateTime now,
}) {
  if (_blank(fullName)) return ProfileFieldError.required;
  if ((bio ?? '').length > 500) return ProfileFieldError.bioTooLong;
  if (dateOfBirth != null &&
      (dateOfBirth.isAfter(now) || dateOfBirth.year < 1900)) {
    return ProfileFieldError.dobInvalid;
  }
  return null;
}

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
final _phone = RegExp(r'^[+0-9][0-9 ()-]{5,28}$');

ProfileFieldError? validateContact({
  String? email,
  String? phone,
  String? linkedin,
  String? github,
  String? portfolio,
}) {
  if (!_blank(email) && !_email.hasMatch(email!.trim())) {
    return ProfileFieldError.emailInvalid;
  }
  if (!_blank(phone) && !_phone.hasMatch(phone!.trim())) {
    return ProfileFieldError.phoneInvalid;
  }
  for (final u in [linkedin, github, portfolio]) {
    final bad = checkOptionalUrl(u);
    if (bad != null) return bad;
  }
  return null;
}

ProfileFieldError? validateObjective(String? text) =>
    (text ?? '').length > 300 ? ProfileFieldError.objectiveTooLong : null;

ProfileFieldError? validateEducationEntry(Education e, int thisYear) {
  if (_blank(e.institution) || _blank(e.degree)) {
    return ProfileFieldError.required;
  }
  for (final y in [e.startYear, e.endYear]) {
    final bad = checkYear(y, thisYear);
    if (bad != null) return bad;
  }
  if (e.startYear != null && e.endYear != null && e.endYear! < e.startYear!) {
    return ProfileFieldError.yearOrder;
  }
  if (e.resultKind == 'cgpa') {
    final scale = e.cgpaScale;
    final c = e.cgpa;
    if (c == null || scale == null || c < 0 || c > scale) {
      return ProfileFieldError.cgpaInvalid;
    }
  } else if (e.resultKind == 'class' && _blank(e.resultClass)) {
    return ProfileFieldError.required;
  }
  return null;
}

ProfileFieldError? validateEmploymentEntry(Employment e) {
  if (_blank(e.title) || _blank(e.companyName)) {
    return ProfileFieldError.required;
  }
  if ((e.description ?? '').length > 500) {
    return ProfileFieldError.descriptionTooLong;
  }
  if (!e.isCurrent &&
      e.startDate != null &&
      e.endDate != null &&
      e.endDate!.isBefore(e.startDate!)) {
    return ProfileFieldError.dateOrder;
  }
  return null;
}

ProfileFieldError? validateTrainingEntry(Training t, int thisYear) {
  if (_blank(t.title)) return ProfileFieldError.required;
  return checkYear(t.year, thisYear);
}

ProfileFieldError? validateLanguageEntry(LanguageSkill l) =>
    _blank(l.name) ? ProfileFieldError.required : null;

ProfileFieldError? validateProjectEntry(Project p, int thisYear) {
  if (_blank(p.title)) return ProfileFieldError.required;
  if ((p.description ?? '').length > 1000) {
    return ProfileFieldError.descriptionTooLong;
  }
  return checkOptionalUrl(p.link) ?? checkYear(p.year, thisYear);
}

ProfileFieldError? validateReferenceEntry(Reference r) =>
    _blank(r.name) ? ProfileFieldError.required : null;

/// CV: PDF only, up to 5 MB. Photo: png or jpg, up to 2 MB.
ProfileFieldError? validateCvFile(String mime, int bytes) {
  if (mime != 'application/pdf') return ProfileFieldError.fileTypeInvalid;
  if (bytes > 5 * 1024 * 1024) return ProfileFieldError.fileTooLarge;
  return null;
}

ProfileFieldError? validatePhotoFile(String mime, int bytes) {
  if (mime != 'image/png' && mime != 'image/jpeg') {
    return ProfileFieldError.fileTypeInvalid;
  }
  if (bytes > 2 * 1024 * 1024) return ProfileFieldError.fileTooLarge;
  return null;
}

ProfileFieldError? validateCertificateFile(String mime, int bytes) {
  const ok = {'application/pdf', 'image/png', 'image/jpeg'};
  if (!ok.contains(mime)) return ProfileFieldError.fileTypeInvalid;
  if (bytes > 5 * 1024 * 1024) return ProfileFieldError.fileTooLarge;
  return null;
}
