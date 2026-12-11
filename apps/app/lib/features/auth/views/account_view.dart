import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/views/notification_bell.dart';
import '../../opportunities/controllers/opportunity_list_controller.dart';
import '../../opportunities/views/opportunity_tile.dart';
import '../../profile/controllers/completeness_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../referrals/controllers/my_referrals_controller.dart';
import '../../staff/controllers/staff_controller.dart';
import '../../staff/models/staff_models.dart';
import '../controllers/auth_controller.dart';

/// Signed-in home: a dashboard with a greeting, profile strength, a few live numbers, the
/// newest opportunities and a tile for each feature. The numbers are decoration: if one
/// cannot load, its card simply shows a dash.
class AccountView extends ConsumerStatefulWidget {
  const AccountView({super.key});

  @override
  ConsumerState<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends ConsumerState<AccountView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      for (final load in [
        () => ref.read(profileControllerProvider.notifier).load(silent: true),
        () => ref.read(opportunityListControllerProvider.notifier).load(),
        () => ref.read(myReferralsControllerProvider.notifier).load(),
      ]) {
        try {
          await load();
        } catch (_) {
          // Decorative data only; each feature screen reports its own errors.
        }
        if (!mounted) return;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final user = ref.watch(authControllerProvider).user;
    final isStaff = switch (ref.watch(myRolesProvider)) {
      AsyncData(:final value) => hasStaffRole(value),
      _ => false,
    };
    final isAlumni = switch (ref.watch(myRolesProvider)) {
      AsyncData(:final value) => value.contains('alumni'),
      _ => false,
    };
    final profile = ref.watch(profileControllerProvider);
    final score = ref.watch(completenessControllerProvider);
    final opps = ref.watch(opportunityListControllerProvider);
    final refs = ref.watch(myReferralsControllerProvider);

    final fullName = profile.bundle?.profile?.fullName ?? '';
    final name = fullName.isNotEmpty
        ? fullName.split(' ').first
        : (user?.email.split('@').first ?? '');
    final openReferrals = refs.items.where((r) => r.status.isOpen).length;

    final actions = <_Action>[
      _Action(
        'hubProfile',
        Icons.person_outline,
        l.hubProfile,
        l.hubProfileSub,
        '/profile',
      ),
      _Action(
        'hubOpportunities',
        Icons.work_outline,
        l.hubOpportunities,
        null,
        '/opportunities',
      ),
      _Action(
        'hubForum',
        Icons.forum_outlined,
        l.hubForum,
        l.hubForumSub,
        '/forum',
      ),
      _Action(
        'hubMyReferrals',
        Icons.handshake_outlined,
        l.hubMyReferrals,
        null,
        '/referrals/mine',
      ),
      _Action(
        'hubReferralInbox',
        Icons.inbox_outlined,
        l.hubReferralInbox,
        null,
        '/referrals/inbox',
      ),
      _Action(
        'hubMeetings',
        Icons.event_available_outlined,
        l.hubMeetings,
        l.hubMeetingsSub,
        '/meetings',
      ),
      _Action(
        'hubClasses',
        Icons.school_outlined,
        l.hubClasses,
        l.hubClassesSub,
        '/classes',
      ),
      _Action(
        'hubUpcoming',
        Icons.event_available_outlined,
        l.hubUpcoming,
        l.hubUpcomingSub,
        '/upcoming',
      ),
      _Action(
        'hubJoinClass',
        Icons.login,
        l.clsJoin,
        null,
        '/classes/join',
      ),
      _Action(
        'hubBusiness',
        Icons.storefront_outlined,
        l.hubBusiness,
        l.hubBusinessSub,
        '/business',
      ),
      _Action(
        'hubEvents',
        Icons.event_outlined,
        l.hubEvents,
        l.hubEventsSub,
        '/events',
      ),
      _Action(
        'hubAnnouncements',
        Icons.campaign_outlined,
        l.hubAnnouncements,
        l.hubAnnouncementsSub,
        '/announcements',
      ),
      if (isAlumni)
        _Action(
          'hubAskInbox',
          Icons.mark_chat_unread_outlined,
          l.routerInboxTitle,
          l.routerInboxSub,
          '/ask/inbox',
        ),
      _Action(
        'hubOffers',
        Icons.volunteer_activism_outlined,
        l.hubOffers,
        l.hubOffersSub,
        '/profile/offers',
      ),
      _Action(
        'hubVerify',
        Icons.verified_user_outlined,
        l.hubVerify,
        l.hubVerifySub,
        '/verify',
      ),
      _Action(
        'hubPrivacy',
        Icons.privacy_tip_outlined,
        l.hubPrivacy,
        l.hubPrivacySub,
        '/privacy',
      ),
    ];
    final staffActions = <_Action>[
      _Action(
        'hubOppModeration',
        Icons.rule,
        l.hubOppModeration,
        null,
        '/staff/opportunities',
      ),
      _Action(
        'hubClassroomCounts',
        Icons.bar_chart_outlined,
        l.hubClassroomCounts,
        null,
        '/staff/classroom',
      ),
      _Action(
        'hubTeacherReview',
        Icons.how_to_reg_outlined,
        l.hubTeacherReview,
        null,
        '/staff/teachers',
      ),
      _Action(
        'hubBizReview',
        Icons.fact_check_outlined,
        l.hubBizReview,
        null,
        '/staff/business',
      ),
      _Action(
        'hubBizCats',
        Icons.category_outlined,
        l.hubBizCats,
        null,
        '/staff/business/categories',
      ),
      _Action(
        'hubPlacements',
        Icons.badge_outlined,
        l.hubPlacements,
        null,
        '/staff/placements',
      ),
      _Action(
        'hubImpact',
        Icons.insights_outlined,
        l.hubImpact,
        l.hubImpactSub,
        '/staff/impact',
      ),
      _Action(
        'hubScam',
        Icons.report_gmailerrorred_outlined,
        l.hubScam,
        null,
        '/staff/scam-keywords',
      ),
      _Action(
        'hubOppSettings',
        Icons.settings_outlined,
        l.hubOppSettings,
        null,
        '/staff/settings',
      ),
      _Action(
        'hubModeration',
        Icons.shield_outlined,
        l.hubModeration,
        l.hubModerationSub,
        '/staff/moderation',
      ),
      _Action(
        'hubStaffQueue',
        Icons.fact_check_outlined,
        l.hubStaffQueue,
        l.hubStaffQueueSub,
        '/staff/verifications',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l.accountTitle),
        actions: const [NotificationBell(), SizedBox(width: 8)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: PageBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Reveal(
                child: Container(
                  key: const Key('dashBanner'),
                  padding: const EdgeInsets.all(22),
                  decoration: brandGradient(radius: 24),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: 16,
                    spacing: 16,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l.dashGreeting(name),
                              key: const Key('dashGreeting'),
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l.dashSubtitle,
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l.signedInAs(user?.email ?? ''),
                              key: const Key('signedInAs'),
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 14,
                        runSpacing: 10,
                        children: [
                          ScoreRing(
                            value: score.score / 100,
                            label: '${score.score}%',
                            onGradient: true,
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l.dashStrength,
                                style: const TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 6),
                              FilledButton(
                                key: const Key('dashComplete'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: Brand.gold,
                                  foregroundColor: const Color(0xFF3A2800),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                ),
                                onPressed: () => context.go('/profile'),
                                child: Text(l.dashComplete),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _Stat(
                      key: const Key('statOpps'),
                      icon: Icons.work_outline,
                      label: l.dashOpenOpps,
                      value: opps.loading && opps.items.isEmpty
                          ? '–'
                          : '${opps.items.length}',
                      onTap: () => context.go('/opportunities'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _Stat(
                      key: const Key('statRefs'),
                      icon: Icons.handshake_outlined,
                      label: l.dashOpenReferrals,
                      value: refs.loading && refs.items.isEmpty
                          ? '–'
                          : '$openReferrals',
                      color: Brand.gold,
                      onTap: () => context.go('/referrals/mine'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.dashLatest,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  TextButton(
                    key: const Key('dashSeeAll'),
                    onPressed: () => context.go('/opportunities'),
                    child: Text(l.dashSeeAll),
                  ),
                ],
              ),
              if (opps.items.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(l.dashNoOpps, style: theme.textTheme.bodyMedium),
                )
              else
                for (final o in opps.items.take(3)) OpportunityTile(item: o),
              const SizedBox(height: 20),
              Text(l.dashQuick, style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              _ActionGrid(actions: actions),
              if (isStaff) ...[
                const SizedBox(height: 20),
                Text(l.dashStaff, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                _ActionGrid(actions: staffActions),
              ],
              const SizedBox(height: 24),
              Center(
                child: OutlinedButton.icon(
                  key: const Key('signOutButton'),
                  icon: const Icon(Icons.logout),
                  onPressed: () =>
                      ref.read(authControllerProvider.notifier).signOut(),
                  label: Text(l.signOut),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Action {
  const _Action(this.key, this.icon, this.title, this.subtitle, this.path);
  final String key;
  final IconData icon;
  final String title;
  final String? subtitle;
  final String path;
}

class _Stat extends StatelessWidget {
  const _Stat({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.color,
  });
  final IconData icon;
  final String label;
  final String value;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return HoverLift(
      child: Pressable(
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconBadge(icon, color: color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          value,
                          style: t.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          label,
                          style: t.bodySmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid({required this.actions});
  final List<_Action> actions;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth >= 900 ? 3 : (box.maxWidth >= 560 ? 2 : 1);
        const gap = 12.0;
        final w = (box.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final (i, a) in actions.indexed)
              SizedBox(
                width: w,
                child: StaggerIn(
                  index: i,
                  child: HoverLift(
                    child: Pressable(
                      child: Card(
                        margin: EdgeInsets.zero,
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          key: Key(a.key),
                          onTap: () => context.go(a.path),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                IconBadge(a.icon),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        a.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      if (a.subtitle != null)
                                        Text(
                                          a.subtitle!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
