import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/meeting_controllers.dart';
import '../models/meeting_models.dart';
import 'meeting_text.dart';
import 'time_offer_dialog.dart';

/// A student asks an alumnus for a meeting and may suggest up to 3 times.
class MeetingRequestScreen extends ConsumerStatefulWidget {
  const MeetingRequestScreen({super.key});

  @override
  ConsumerState<MeetingRequestScreen> createState() =>
      _MeetingRequestScreenState();
}

class _MeetingRequestScreenState extends ConsumerState<MeetingRequestScreen> {
  final _topic = TextEditingController();
  final _message = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(meetingRequestControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _topic.dispose();
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(meetingRequestControllerProvider);
    final c = ref.read(meetingRequestControllerProvider.notifier);
    final d = state.draft;
    final fmt = DateFormat.yMMMEd().add_jm();
    return Scaffold(
      appBar: AppBar(
        title: Text(l.mtFormTitle),
        leading: BackButton(onPressed: () => context.go('/meetings')),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: PageBody(
                maxWidth: 640,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    if (state.candidates.isEmpty && state.error == null)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          l.mtNoCandidates,
                          key: const Key('mtNoCandidates'),
                        ),
                      )
                    else ...[
                      DropdownButtonFormField<String>(
                        key: const Key('mtWho'),
                        initialValue: d.alumniId,
                        decoration: InputDecoration(labelText: l.mtWho),
                        items: [
                          for (final a in state.candidates)
                            DropdownMenuItem(
                              value: a.userId,
                              child: Text(
                                [
                                  a.fullName,
                                  if ((a.headline ?? '').isNotEmpty)
                                    a.headline!,
                                ].join(' · '),
                              ),
                            ),
                        ],
                        onChanged: (v) =>
                            c.edit((x) => x.copyWith(alumniId: v)),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<MeetingKind>(
                        key: const Key('mtKind'),
                        segments: [
                          for (final k in MeetingKind.values)
                            ButtonSegment(
                              value: k,
                              label: Text(meetingKindText(l, k)),
                            ),
                        ],
                        selected: {d.kind},
                        onSelectionChanged: (s) =>
                            c.edit((x) => x.copyWith(kind: s.first)),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const Key('mtTopic'),
                        controller: _topic,
                        onChanged: (v) => c.edit((x) => x.copyWith(topic: v)),
                        decoration: InputDecoration(labelText: l.mtTopic),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const Key('mtMessage'),
                        controller: _message,
                        maxLines: 3,
                        maxLength: 500,
                        onChanged: (v) => c.edit((x) => x.copyWith(message: v)),
                        decoration: InputDecoration(labelText: l.mtMessage),
                      ),
                      Text(
                        l.mtTimes,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      for (var i = 0; i < d.times.length; i++)
                        ListTile(
                          key: Key('mtTime-$i'),
                          dense: true,
                          leading: const Icon(Icons.schedule),
                          title: Text(
                            '${fmt.format(d.times[i].startsAt)} · ${l.mtMinutes(d.times[i].durationMin)}',
                          ),
                          trailing: IconButton(
                            key: Key('mtTimeRemove-$i'),
                            icon: const Icon(Icons.close),
                            onPressed: () => c.removeTime(i),
                          ),
                        ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          key: const Key('mtAddTime'),
                          icon: const Icon(Icons.add),
                          onPressed: () async {
                            final t = await showTimeOfferDialog(context);
                            if (t != null) c.addTime(t);
                          },
                          label: Text(l.mtAddTime),
                        ),
                      ),
                      for (final i in state.issues)
                        Text(
                          meetingIssueText(l, i),
                          key: Key('mtIssue-${i.name}'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      if (state.error != null)
                        Text(
                          opportunityErrorText(l, state.error!),
                          key: const Key('opError'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      if (state.submitted)
                        Text(l.mtSent, key: const Key('mtSent')),
                      const SizedBox(height: 12),
                      FilledButton(
                        key: const Key('mtSubmit'),
                        onPressed: state.submitting
                            ? null
                            : () async {
                                final ok = await c.submit();
                                if (ok && context.mounted) {
                                  context.go('/meetings');
                                }
                              },
                        child: Text(l.mtSend),
                      ),
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
