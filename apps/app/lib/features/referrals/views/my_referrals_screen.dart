import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../notifications/views/notification_bell.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/my_referrals_controller.dart';
import 'referral_text.dart';
import 'timeline.dart';

/// Section f: the student's requests, a timeline for each, and Withdraw while it is open.
class MyReferralsScreen extends ConsumerStatefulWidget {
  const MyReferralsScreen({super.key});

  @override
  ConsumerState<MyReferralsScreen> createState() => _MyReferralsScreenState();
}

class _MyReferralsScreenState extends ConsumerState<MyReferralsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(myReferralsControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(myReferralsControllerProvider);
    final ctrl = ref.read(myReferralsControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.rfMyReferrals),
        leading: BackButton(onPressed: () => context.go('/opportunities')),
        actions: const [NotificationBell(), SizedBox(width: 8)],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: state.loading
              ? const SkeletonList()
              : ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    if (state.error != null) Text(opportunityErrorText(l, state.error!), key: const Key('rfError')),
                    if (state.items.isEmpty) EmptyState(key: const Key('rfMineEmpty'), icon: Icons.handshake_outlined, title: l.rfMineEmpty),
                    for (final r in state.items)
                      Card(
                        key: Key('rf-${r.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.opportunityTitle ?? '', style: Theme.of(context).textTheme.titleMedium),
                              Text(l.rfAskedPerson(r.alumniName ?? '')),
                              Chip(key: Key('rfStatus-${r.id}'), label: Text(referralStatusText(l, r.status))),
                              ReferralTimeline(events: r.events),
                              if (r.status.isOpen)
                                TextButton(
                                  key: Key('rfWithdraw-${r.id}'),
                                  onPressed: state.busy ? null : () => ctrl.withdraw(r.id),
                                  child: Text(l.rfWithdraw),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
