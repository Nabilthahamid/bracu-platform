import '../models/profile_models.dart';

ProfileFieldError? validateProfileForm({
  String? headline,
  String? bio,
  int? batchYear,
  String? linkedin,
  String? github,
  required int thisYear,
}) {
  if ((headline ?? '').length > 200) return ProfileFieldError.headlineTooLong;
  if ((bio ?? '').length > 2000) return ProfileFieldError.bioTooLong;
  if (batchYear != null && (batchYear < 1990 || batchYear > thisYear + 6)) {
    return ProfileFieldError.yearInvalid;
  }
  for (final url in [linkedin, github]) {
    if (url != null && url.trim().isNotEmpty && !isHttpsUrl(url.trim())) {
      return ProfileFieldError.urlInvalid;
    }
  }
  return null;
}

bool isHttpsUrl(String v) {
  final u = Uri.tryParse(v);
  return u != null && u.scheme == 'https' && u.host.contains('.');
}

ProfileFieldError? validateEducation({
  int? start,
  int? end,
  required int thisYear,
}) {
  for (final y in [start, end]) {
    if (y != null && (y < 1950 || y > thisYear + 8)) {
      return ProfileFieldError.yearInvalid;
    }
  }
  if (start != null && end != null && end < start) {
    return ProfileFieldError.yearOrder;
  }
  return null;
}
