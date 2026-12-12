import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/meeting_controllers.dart';
import 'meeting_text.dart';
import 'time_offer_dialog.dart';
import '../../../core/widgets/interactive_widgets.dart';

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
  final _search = TextEditingController();
  String _query = '';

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
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(meetingRequestControllerProvider);
    final c = ref.read(meetingRequestControllerProvider.notifier);
    final d = state.draft;
    final fmt = DateFormat.yMMMEd().add_jm();
    final q = _query.trim().toLowerCase();
    final matches = [
      for (final a in state.candidates)
        if (q.isEmpty ||
            '${a.fullName} ${a.headline ?? ''} ${a.topics.join(' ')}'
                .toLowerCase()
                .contains(q))
          a,
    ];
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
                      Text(
                        l.mtWho,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        key: const Key('mtSearch'),
                        controller: _search,
                        onChanged: (v) => setState(() => _query = v),
                        decoration: InputDecoration(
                          hintText: l.mtSearch,
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (matches.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(l.mtNoMatch, key: const Key('mtNoMatch')),
                        )
                      else
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 240),
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: ListView(
                              shrinkWrap: true,
                              children: [
                                for (final a in matches)
                                  ListTile(
                                    key: Key('mtPick-${a.userId}'),
                                    selected: a.userId == d.alumniId,
                                    leading: CircleAvatar(
                                      child: Text(
                                        a.fullName.isEmpty
                                            ? '?'
                                            : a.fullName[0].toUpperCase(),
                                      ),
                                    ),
                                    title: Text(a.fullName),
                                    subtitle: (a.headline ?? '').isEmpty
                                        ? null
                                        : Text(a.headline!),
                                    trailing: a.userId == d.alumniId
                                        ? const Icon(Icons.check_circle)
                                        : null,
                                    onTap: () => c.edit(
                                      (x) => x.copyWith(alumniId: a.userId),
                                    ),
                                  ),
                              ],
                            ),
                          ),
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
                      const SizedBox(height: 12),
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
                      BusyButton(
                        key: const Key('mtSubmit'),
                        busy: state.submitting,
                        label: l.mtSend,
                        onPressed: () async {
                          final ok = await c.submit();
                          if (ok && context.mounted) {
                            showFeedback(context, l.mtSent);
                            context.go('/meetings');
                          }
                        },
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
