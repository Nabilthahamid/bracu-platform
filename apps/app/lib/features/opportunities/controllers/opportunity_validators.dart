import '../models/opportunity_draft.dart';
import '../models/opportunity_states.dart';

/// Mirrors the server rule for links (the database is the real check): https only, at most 500
/// characters, a real host name, no IP address, no user info, no known URL shortener.
bool isAllowedOpportunityLink(String url) {
  final v = url.trim();
  if (v.isEmpty || v.length > 500 || v.contains(RegExp(r'\s'))) return false;
  final u = Uri.tryParse(v);
  if (u == null || u.scheme != 'https' || u.userInfo.isNotEmpty) return false;
  final host = u.host.toLowerCase();
  if (!host.contains('.')) return false;
  if (RegExp(r'^[0-9.]+$').hasMatch(host)) return false;
  const shorteners = ['bit.ly', 'tinyurl.com', 't.co', 'goo.gl', 'cutt.ly', 'is.gd'];
  return !shorteners.any((s) => host == s || host.endsWith('.$s'));
}

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
bool isAllowedEmail(String v) => v.trim().length <= 200 && _email.hasMatch(v.trim());

/// Every problem with the post form, so all errors show at once.
Set<DraftIssue> validateDraft(OpportunityDraft d, DateTime now) {
  final out = <DraftIssue>{};
  final title = d.title.trim().length;
  if (title < 5) out.add(DraftIssue.titleShort);
  if (title > 250) out.add(DraftIssue.titleLong);
  if (d.organization.trim().length < 2) out.add(DraftIssue.organizationMissing);
  final desc = d.description.trim().length;
  if (desc < 20) out.add(DraftIssue.descriptionShort);
  if (desc > 5000) out.add(DraftIssue.descriptionLong);
  if (d.skills.length > 15) out.add(DraftIssue.skillsTooMany);
  if (d.minCgpa != null && (d.minCgpa! < 0 || d.minCgpa! > 4)) out.add(DraftIssue.cgpaRange);
  if (d.deadlineAt != null && !d.deadlineAt!.isAfter(now)) out.add(DraftIssue.deadlinePast);
  final url = d.applyUrl.trim();
  final mail = d.applyEmail.trim();
  if (url.isEmpty && mail.isEmpty) out.add(DraftIssue.contactMissing);
  if (url.isNotEmpty && !isAllowedOpportunityLink(url)) out.add(DraftIssue.linkInvalid);
  if (mail.isNotEmpty && !isAllowedEmail(mail)) out.add(DraftIssue.emailInvalid);
  return out;
}
