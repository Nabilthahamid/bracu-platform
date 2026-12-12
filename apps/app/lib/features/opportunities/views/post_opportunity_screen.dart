import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/post_opportunity_controller.dart';
import '../models/opportunity.dart';
import '../models/opportunity_draft.dart';
import '../models/opportunity_states.dart';
import 'opportunity_text.dart';

String _issueText(AppLocalizations l, DraftIssue i) => switch (i) {
  DraftIssue.titleShort => l.opIssueTitleShort,
  DraftIssue.titleLong => l.opIssueTitleLong,
  DraftIssue.organizationMissing => l.opIssueOrganization,
  DraftIssue.descriptionShort => l.opIssueDescShort,
  DraftIssue.descriptionLong => l.opIssueDescLong,
  DraftIssue.skillsTooMany => l.opIssueSkills,
  DraftIssue.cgpaRange => l.opIssueCgpa,
  DraftIssue.deadlinePast => l.opIssueDeadline,
  DraftIssue.contactMissing => l.opIssueContact,
  DraftIssue.linkInvalid => l.opErrLink,
  DraftIssue.emailInvalid => l.opErrEmail,
};

/// Section c: the post form, a preview, and a notice that staff review the post first.
/// With [editing] it changes an existing post (an edit to an approved post goes back to review).
class PostOpportunityScreen extends ConsumerStatefulWidget {
  const PostOpportunityScreen({super.key, this.editing});
  final Opportunity? editing;

  @override
  ConsumerState<PostOpportunityScreen> createState() => _PostOpportunityScreenState();
}

class _PostOpportunityScreenState extends ConsumerState<PostOpportunityScreen> {
  final _title = TextEditingController();
  final _org = TextEditingController();
  final _desc = TextEditingController();
  final _skills = TextEditingController();
  final _cgpa = TextEditingController();
  final _degree = TextEditingController();
  final _location = TextEditingController();
  final _url = TextEditingController();
  final _email = TextEditingController();
  OpportunityType _type = OpportunityType.job;
  bool _remote = false;
  bool _referral = false;
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    if (e != null) {
      final d = OpportunityDraft.fromOpportunity(e);
      _type = d.type;
      _title.text = d.title;
      _org.text = d.organization;
      _desc.text = d.description;
      _skills.text = d.skills.join(', ');
      _cgpa.text = d.minCgpa?.toString() ?? '';
      _degree.text = d.degree;
      _location.text = d.location;
      _url.text = d.applyUrl;
      _email.text = d.applyEmail;
      _remote = d.isRemote;
      _referral = d.hasReferral;
      _deadline = d.deadlineAt;
    }
    Future.microtask(() => ref.read(postOpportunityControllerProvider.notifier).start(editing: e));
  }

  @override
  void dispose() {
    for (final c in [_title, _org, _desc, _skills, _cgpa, _degree, _location, _url, _email]) {
      c.dispose();
    }
    super.dispose();
  }

  OpportunityDraft _draft() => OpportunityDraft(
    type: _type,
    title: _title.text,
    organization: _org.text,
    description: _desc.text,
    skills: [for (final s in _skills.text.split(',')) if (s.trim().isNotEmpty) s.trim()],
    minCgpa: double.tryParse(_cgpa.text.trim()),
    degree: _degree.text,
    location: _location.text,
    isRemote: _remote,
    deadlineAt: _deadline,
    applyUrl: _url.text,
    applyEmail: _email.text,
    hasReferral: _referral,
  );

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 730)),
      initialDate: _deadline ?? now.add(const Duration(days: 14)),
    );
    if (d != null) setState(() => _deadline = DateTime(d.year, d.month, d.day, 23, 59));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(postOpportunityControllerProvider);
    final ctrl = ref.read(postOpportunityControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editing == null ? l.opPostTitle : l.opEditTitle),
        leading: BackButton(onPressed: () => context.go('/opportunities')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: !state.canPost
              ? Center(child: Text(l.opErrNotAllowed, key: const Key('pNotAllowed')))
              : state.submitted
              ? _Done(editing: widget.editing != null)
              : state.showPreview
              ? _Preview(draft: state.draft)
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(l.opReviewNotice, key: const Key('pNotice')),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 6, runSpacing: 6,
                      children: [
                        for (final t in OpportunityType.values)
                          ChoiceChip(
                            key: Key('pType-${t.name}'),
                            label: Text(opportunityTypeText(l, t)),
                            selected: _type == t,
                            onSelected: (_) => setState(() => _type = t),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(key: const Key('pTitle'), controller: _title, decoration: InputDecoration(labelText: l.opFieldTitle)),
                    const SizedBox(height: 12),
                    TextField(key: const Key('pOrg'), controller: _org, decoration: InputDecoration(labelText: l.opFieldOrganization)),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('pDesc'),
                      controller: _desc,
                      minLines: 4,
                      maxLines: 10,
                      decoration: InputDecoration(labelText: l.opFieldDescription),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('pSkills'),
                      controller: _skills,
                      decoration: InputDecoration(labelText: l.opFieldSkills, helperText: l.opFieldSkillsHelp),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('pCgpa'),
                      controller: _cgpa,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(labelText: l.opFieldMinCgpa),
                    ),
                    const SizedBox(height: 12),
                    TextField(key: const Key('pDegree'), controller: _degree, decoration: InputDecoration(labelText: l.opFieldDegree)),
                    const SizedBox(height: 12),
                    TextField(key: const Key('pLocation'), controller: _location, decoration: InputDecoration(labelText: l.opLocation)),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      key: const Key('pRemote'),
                      title: Text(l.opRemote),
                      value: _remote,
                      onChanged: (v) => setState(() => _remote = v),
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      key: const Key('pDeadline'),
                      title: Text(_deadline == null ? l.opFieldDeadline : l.opDeadlineOn(DateFormat.yMMMd().format(_deadline!))),
                      trailing: const Icon(Icons.event),
                      onTap: _pickDeadline,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('pUrl'),
                      controller: _url,
                      keyboardType: TextInputType.url,
                      decoration: InputDecoration(labelText: l.opFieldLink, helperText: l.opFieldLinkHelp),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('pEmail'),
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(labelText: l.opFieldEmail),
                    ),
                    const SizedBox(height: 12),
                    if (state.isAlumni)
                      SwitchListTile(
                        key: const Key('pHasReferral'),
                        title: Text(l.opFieldHasReferral),
                        value: _referral,
                        onChanged: (v) => setState(() => _referral = v),
                      ),
                    for (final i in state.issues)
                      Text(_issueText(l, i), key: Key('pIssue-${i.name}'), style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    if (state.error != null)
                      Text(opportunityErrorText(l, state.error!), key: const Key('pError'), style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        OutlinedButton(
                          key: const Key('pPreview'),
                          onPressed: () {
                            ctrl.setDraft(_draft());
                            ctrl.showPreview();
                          },
                          child: Text(l.opPreview),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          key: const Key('pSubmit'),
                          onPressed: state.submitting
                              ? null
                              : () {
                                  ctrl.setDraft(_draft());
                                  ctrl.submit();
                                },
                          child: Text(l.opSubmit),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _Preview extends ConsumerWidget {
  const _Preview({required this.draft});
  final OpportunityDraft draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final ctrl = ref.read(postOpportunityControllerProvider.notifier);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l.opPreviewHint, key: const Key('pPreviewHint')),
        const SizedBox(height: 8),
        Text(draft.title, style: Theme.of(context).textTheme.titleLarge, key: const Key('pPreviewTitle')),
        Text(draft.organization),
        Chip(label: Text(opportunityTypeText(l, draft.type))),
        const SizedBox(height: 8),
        Text(draft.description),
        const SizedBox(height: 8),
        Text(l.opReviewNotice),
        const SizedBox(height: 12),
        Row(
          children: [
            OutlinedButton(key: const Key('pBack'), onPressed: ctrl.backToForm, child: Text(l.opBackToForm)),
            const SizedBox(width: 8),
            FilledButton(key: const Key('pSubmit'), onPressed: ctrl.submit, child: Text(l.opSubmit)),
          ],
        ),
      ],
    );
  }
}

class _Done extends StatelessWidget {
  const _Done({required this.editing});
  final bool editing;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.opSubmitted, key: const Key('pDone'), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          FilledButton(
            key: const Key('pGoMine'),
            onPressed: () => context.go('/opportunities/mine'),
            child: Text(l.opMyPosts),
          ),
        ],
      ),
    );
  }
}
