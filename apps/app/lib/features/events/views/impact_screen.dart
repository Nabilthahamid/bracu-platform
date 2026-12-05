import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/events_controllers.dart';

/// Staff only: the impact dashboard. Totals only; a placement counts only once staff verified it.
class ImpactScreen extends ConsumerWidget {
  const ImpactScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.imTitle,
      onStaff: (r) => r.read(impactControllerProvider.notifier).load(),
      child: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(impactControllerProvider);
          final c = ref.read(impactControllerProvider.notifier);
          final s = state.summary;
          Widget stat(
            String key,
            IconData icon,
            String label,
            int value, {
            Color? color,
          }) => SizedBox(
            width: 230,
            child: Card(
              key: Key(key),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    IconBadge(icon, color: color),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$value',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          Text(
                            label,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
          return SingleChildScrollView(
            child: PageBody(
              maxWidth: 900,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(l.imHelp),
                  const SizedBox(height: 8),
                  SegmentedButton<int>(
                    key: const Key('imDays'),
                    segments: [
                      for (final d in const [7, 30, 90])
                        ButtonSegment(value: d, label: Text(l.imDaysLabel(d))),
                    ],
                    selected: {state.days},
                    onSelectionChanged: (v) => c.load(days: v.first),
                  ),
                  const SizedBox(height: 12),
                  if (state.error != null)
                    Text(
                      opportunityErrorText(l, state.error!),
                      key: const Key('opError'),
                    ),
                  if (state.loading && s == null)
                    const Center(child: CircularProgressIndicator())
                  else if (s != null) ...[
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        stat(
                          'imMembers',
                          Icons.groups_outlined,
                          l.imMembers,
                          s.activeMembers,
                        ),
                        stat(
                          'imNew',
                          Icons.person_add_alt,
                          l.imNew,
                          s.newMembers,
                        ),
                        stat(
                          'imPlacements',
                          Icons.badge_outlined,
                          l.imPlacements,
                          s.verifiedPlacements,
                          color: const Color(0xFFF2A900),
                        ),
                        stat(
                          'imOpps',
                          Icons.work_outline,
                          l.imOpps,
                          s.openOpportunities,
                        ),
                        stat(
                          'imReferrals',
                          Icons.handshake_outlined,
                          l.imReferrals,
                          s.referralsPeriod,
                        ),
                        stat(
                          'imQuestions',
                          Icons.forum_outlined,
                          l.imQuestions,
                          s.questionsPeriod,
                        ),
                        stat(
                          'imEvents',
                          Icons.event_outlined,
                          l.imEvents,
                          s.upcomingEvents,
                        ),
                        stat(
                          'imRsvps',
                          Icons.how_to_reg_outlined,
                          l.imRsvps,
                          s.rsvpsPeriod,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l.imByStatus,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (s.referralsByStatus.isEmpty)
                      Text(l.imNoReferrals)
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final e in s.referralsByStatus.entries)
                            Chip(
                              label: Text(
                                '${e.key.replaceAll('_', ' ')}: ${e.value}',
                              ),
                            ),
                        ],
                      ),
                  ],
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.go('/staff/placements'),
                    child: Text(l.hubPlacements),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
