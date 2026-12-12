import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/referral_request_controller.dart';
import '../models/referral_states.dart';

/// Section e: choose a candidate, attach one of your uploaded files, write a message.
class ReferralRequestScreen extends ConsumerStatefulWidget {
  const ReferralRequestScreen({super.key, required this.opportunityId});
  final String opportunityId;

  @override
  ConsumerState<ReferralRequestScreen> createState() => _ReferralRequestScreenState();
}

class _ReferralRequestScreenState extends ConsumerState<ReferralRequestScreen> {
  final _message = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(referralRequestControllerProvider(widget.opportunityId).notifier).load());
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = referralRequestControllerProvider(widget.opportunityId);
    final state = ref.watch(p);
    final ctrl = ref.read(p.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.rfRequestTitle),
        leading: BackButton(onPressed: () => context.go('/opportunities/${widget.opportunityId}')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: state.loading
              ? const Center(child: CircularProgressIndicator())
              : state.submitted
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l.rfRequestSent, key: const Key('rfSent')),
                      const SizedBox(height: 12),
                      FilledButton(
                        key: const Key('rfGoMine'),
                        onPressed: () => context.go('/referrals/mine'),
                        child: Text(l.rfMyReferrals),
                      ),
                    ],
                  ),
                )
              : state.candidates.isEmpty
              ? Center(child: Text(state.error == null ? l.rfNoCandidates : opportunityErrorText(l, state.error!), key: const Key('rfNone')))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(l.rfChoosePerson, style: Theme.of(context).textTheme.titleSmall),
                    for (final c in state.candidates)
                      ListTile(
                        key: Key('rfCandidate-${c.userId}'),
                        title: Text(c.fullName ?? ''),
                        subtitle: Text([
                          if ((c.headline ?? '').isNotEmpty) c.headline!,
                          c.reason == 'poster' ? l.rfReasonPoster : l.rfReasonColleague,
                        ].join(' · ')),
                        selected: state.candidateId == c.userId,
                        trailing: state.candidateId == c.userId ? const Icon(Icons.check_circle) : null,
                        onTap: () => ctrl.pickCandidate(c.userId),
                      ),
                    const SizedBox(height: 8),
                    Text(l.rfChooseResume, style: Theme.of(context).textTheme.titleSmall),
                    if (state.files.isEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.rfNoResume, key: const Key('rfNoResume')),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: () => context.go('/profile/edit/cv'),
                            child: Text(l.rfUploadCv),
                          ),
                        ],
                      ),
                    for (final f in state.files)
                      ListTile(
                        key: Key('rfFile-${f.id}'),
                        title: Text(f.name),
                        selected: state.fileId == f.id,
                        trailing: state.fileId == f.id ? const Icon(Icons.check_circle) : null,
                        onTap: () => ctrl.pickFile(f.id),
                      ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('rfMessage'),
                      controller: _message,
                      maxLines: 5,
                      onChanged: ctrl.setMessage,
                      decoration: InputDecoration(labelText: l.rfMessage, helperText: l.rfMessageHelp),
                    ),
                    const SizedBox(height: 12),
                    for (final i in state.issues)
                      Text(
                        switch (i) {
                          RequestIssue.candidateMissing => l.rfIssueCandidate,
                          RequestIssue.resumeMissing => l.rfIssueResume,
                          RequestIssue.messageLong => l.rfIssueMessage,
                        },
                        key: Key('rfIssue-${i.name}'),
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                    if (state.error != null)
                      Text(
                        opportunityErrorText(l, state.error!),
                        key: const Key('rfError'),
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                      ),
                    const SizedBox(height: 12),
                    FilledButton(
                      key: const Key('rfSubmit'),
                      onPressed: state.submitting ? null : ctrl.submit,
                      child: Text(l.rfSend),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
