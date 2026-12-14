import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../staff/controllers/staff_controller.dart';
import '../controllers/mentor_controllers.dart';
import '../models/mentor_models.dart';
import 'mentor_dialogs.dart';
import 'mentor_text.dart';

/// "Mentors". A student saves goals and sees the alumni the server suggests, each with the reasons
/// for the match, then asks one to mentor them. An alumnus sees their spots and the requests sent
/// to them. Both see the same request list. The server decides every rule and every status.
class MentorsScreen extends ConsumerStatefulWidget {
  const MentorsScreen({super.key});

  @override
  ConsumerState<MentorsScreen> createState() => _MentorsScreenState();
}

class _MentorsScreenState extends ConsumerState<MentorsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final roles = await ref.read(myRolesProvider.future);
      if (!mounted) return;
      await ref
          .read(mentorsControllerProvider.notifier)
          .load(
            asStudent: roles.contains('student'),
            asMentor: roles.contains('alumni'),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(mentorsControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.mnTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 48),
        child: PageBody(
          maxWidth: 780,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              if (s.error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    mentorErrorText(l, s.error!),
                    key: const Key('mnError'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              if (s.loading && s.goals.isEmpty && s.matches.isEmpty)
                const SkeletonList(count: 3, shrinkWrap: true)
              else if (!s.asStudent && !s.asMentor)
                EmptyState(
                  key: const Key('mnNotForYou'),
                  icon: Icons.group_outlined,
                  title: l.mnNotForYou,
                )
              else ...[
                if (s.asStudent) ..._student(context, l, s),
                if (s.asMentor) ..._mentor(context, l, s),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _student(
    BuildContext context,
    AppLocalizations l,
    MentorsState s,
  ) {
    final ctl = ref.read(mentorsControllerProvider.notifier);
    final t = Theme.of(context).textTheme;
    final goal = s.selectedGoal;
    return [
      Row(
        children: [
          Expanded(child: Text(l.mnGoalsTitle, style: t.titleLarge)),
          FilledButton.tonalIcon(
            key: const Key('mnAddGoal'),
            onPressed: () => showAddGoalDialog(context),
            icon: const Icon(Icons.add),
            label: Text(l.mnAddGoal),
          ),
        ],
      ),
      const SizedBox(height: 8),
      if (s.goals.isEmpty)
        EmptyState(
          key: const Key('mnNoGoals'),
          icon: Icons.flag_outlined,
          title: l.mnNoGoals,
        )
      else ...[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final g in s.goals)
              InputChip(
                key: Key('mnGoal-${g.id}'),
                avatar: const Icon(Icons.flag_outlined, size: 18),
                label: Text(
                  '${goalTypeText(l, g.type)}: ${g.text}',
                  overflow: TextOverflow.ellipsis,
                ),
                selected: g.id == s.selectedGoalId,
                onPressed: () => ctl.selectGoal(g.id),
                deleteIcon: const Icon(Icons.close, size: 18),
                deleteButtonTooltipMessage: l.mnRemoveGoal,
                onDeleted: s.busyId == g.id ? null : () => ctl.removeGoal(g.id),
              ),
          ],
        ),
        if (goal?.targetDate != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              DateFormat.yMMMd().format(goal!.targetDate!),
              style: t.bodySmall,
            ),
          ),
        const SizedBox(height: 20),
        Text(l.mnSuggested, style: t.titleLarge),
        const SizedBox(height: 8),
        if (s.loadingSuggestions && s.suggestions.isEmpty)
          const SkeletonList(count: 2, shrinkWrap: true)
        else if (s.suggestions.isEmpty)
          EmptyState(
            key: const Key('mnNoSuggestions'),
            icon: Icons.search_off,
            title: l.mnNoSuggestions,
          )
        else
          for (var i = 0; i < s.suggestions.length; i++)
            Reveal(
              delay: Duration(milliseconds: 60 * i.clamp(0, 6)),
              child: _SuggestionCard(
                suggestion: s.suggestions[i],
                busy: s.busyId == s.suggestions[i].mentorId,
              ),
            ),
      ],
      const SizedBox(height: 24),
      Text(l.mnMyRequests, style: t.titleLarge),
      const SizedBox(height: 8),
      if (s.asked.isEmpty)
        EmptyState(
          key: const Key('mnNoRequests'),
          icon: Icons.inbox_outlined,
          title: l.mnNoRequests,
        )
      else
        for (final m in s.asked) _MatchCard(match: m, busy: s.busyId == m.id),
    ];
  }

  List<Widget> _mentor(
    BuildContext context,
    AppLocalizations l,
    MentorsState s,
  ) {
    final t = Theme.of(context).textTheme;
    final sum = s.summary ?? const MentorSummary();
    return [
      const SizedBox(height: 16),
      Text(l.mnMentorTitle, style: t.titleLarge),
      const SizedBox(height: 8),
      Card(
        key: const Key('mnSummary'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!sum.mentoring) ...[
                Text(l.mnMentoringOff),
                const SizedBox(height: 8),
                OutlinedButton(
                  key: const Key('mnSettings'),
                  onPressed: () => context.go('/profile/offers'),
                  child: Text(l.mnOpenSettings),
                ),
              ] else ...[
                Text(l.mnSpots(sum.accepted, sum.maxMentees)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: sum.maxMentees == 0
                        ? 0
                        : sum.accepted / sum.maxMentees,
                    minHeight: 8,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(l.mnIncoming, style: t.titleLarge),
      const SizedBox(height: 8),
      if (s.received.isEmpty)
        EmptyState(
          key: const Key('mnNoIncoming'),
          icon: Icons.inbox_outlined,
          title: l.mnNoIncoming,
        )
      else
        for (final m in s.received)
          _MatchCard(match: m, busy: s.busyId == m.id),
    ];
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({required this.suggestion, required this.busy});
  final MentorSuggestion suggestion;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final m = suggestion;
    return HoverLift(
      child: Card(
        key: Key('mnSuggestion-${m.mentorId}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    child: Text(
                      m.fullName.isEmpty ? '?' : m.fullName[0].toUpperCase(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.fullName, style: t.titleMedium),
                        if ((m.headline ?? '').isNotEmpty)
                          Text(m.headline!, style: t.bodySmall),
                        if (m.batchYear != null)
                          Text(l.mnBatch(m.batchYear!), style: t.bodySmall),
                      ],
                    ),
                  ),
                  Text(
                    l.mnMatch(m.percent),
                    key: Key('mnScore-${m.mentorId}'),
                    style: t.labelLarge?.copyWith(color: cs.primary),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: m.percent / 100),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutCubic,
                builder: (_, v, _) => ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: v, minHeight: 6),
                ),
              ),
              if (m.reasons.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final r in m.reasons)
                      Chip(
                        label: Text(r),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: m.alreadyAsked
                    ? Chip(
                        key: Key('mnAsked-${m.mentorId}'),
                        label: Text(
                          m.matchStatus == MatchStatus.accepted
                              ? l.mnYourMentor
                              : l.mnRequested,
                        ),
                      )
                    : FilledButton(
                        key: Key('mnAsk-${m.mentorId}'),
                        onPressed: busy
                            ? null
                            : () async {
                                final msg = await showAskMentorDialog(
                                  context,
                                  m.fullName,
                                );
                                if (msg == null) return;
                                await ref
                                    .read(mentorsControllerProvider.notifier)
                                    .ask(m, msg);
                              },
                        child: Text(l.mnAsk),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchCard extends ConsumerWidget {
  const _MatchCard({required this.match, required this.busy});
  final MentorMatch match;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final c = ref.read(mentorsControllerProvider.notifier);
    final m = match;
    return Card(
      key: Key('mnMatch-${m.id}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const IconBadge(Icons.school_outlined),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.otherName, style: t.titleMedium),
                      if ((m.otherHeadline ?? '').isNotEmpty)
                        Text(m.otherHeadline!, style: t.bodySmall),
                    ],
                  ),
                ),
                Chip(
                  key: Key('mnStatus-${m.id}'),
                  label: Text(matchStatusText(l, m.status)),
                ),
              ],
            ),
            if ((m.goalText ?? '').isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l.mnGoalLabel(m.goalText!)),
            ],
            if ((m.message ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(m.message!, style: t.bodyMedium),
            ],
            if (m.canAnswer || m.canCancel) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (m.canAnswer) ...[
                    FilledButton(
                      key: Key('mnAccept-${m.id}'),
                      onPressed: busy ? null : () => c.answer(m, accept: true),
                      child: Text(l.mnAccept),
                    ),
                    OutlinedButton(
                      key: Key('mnDecline-${m.id}'),
                      onPressed: busy ? null : () => c.answer(m, accept: false),
                      child: Text(l.mnDecline),
                    ),
                  ],
                  if (m.canCancel)
                    OutlinedButton(
                      key: Key('mnCancel-${m.id}'),
                      onPressed: busy ? null : () => c.cancel(m),
                      child: Text(
                        m.status == MatchStatus.accepted
                            ? l.mnEnd
                            : l.mnWithdraw,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
