import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/failure_text.dart';
import '../../notifications/views/notification_bell.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/completeness_controller.dart';
import '../controllers/profile_controller.dart';
import '../models/profile_bundle.dart';
import '../models/skill.dart';
import 'profile_error_text.dart';
import 'verified_badge.dart';

const profileSections = [
  'personal',
  'contact',
  'objective',
  'education',
  'employment',
  'training',
  'skills',
  'languages',
  'projects',
  'references',
  'cv',
];

/// "My profile": a banner with the photo, name and completeness ring, then one card per
/// section (11) in two columns on wide screens, each with an edit button. A View talks only
/// to its controllers.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(profileControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    final done = ref.watch(completenessControllerProvider);
    final bundle = state.bundle;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.profileTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
        actions: const [NotificationBell(), SizedBox(width: 8)],
      ),
      body: state.loading && bundle == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 32),
              child: PageBody(
                maxWidth: 1000,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (state.failure != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          dataFailureText(l, state.failure!),
                          key: const Key('profileFailure'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    if (bundle != null) ...[
                      Reveal(
                        child: _Header(
                          bundle: bundle,
                          photoUrl: state.photoUrl,
                          score: done.score,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _Completeness(score: done.score, missing: done.missing),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          key: const Key('importResumeButton'),
                          onPressed: () => context.go('/profile/resume'),
                          icon: const Icon(Icons.upload_file),
                          label: Text(l.importResumeButton),
                        ),
                      ),
                      const SizedBox(height: 8),
                      LayoutBuilder(
                        builder: (context, box) {
                          final two = box.maxWidth >= 760;
                          const gap = 12.0;
                          final w = two
                              ? (box.maxWidth - gap) / 2
                              : box.maxWidth;
                          return Wrap(
                            spacing: gap,
                            runSpacing: 0,
                            children: [
                              for (final code in profileSections)
                                SizedBox(
                                  width: w,
                                  child: _SectionCard(
                                    code: code,
                                    bundle: bundle,
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.bundle,
    required this.photoUrl,
    required this.score,
  });
  final ProfileBundle bundle;
  final String? photoUrl;
  final int score;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final p = bundle.profile;
    final name = p?.fullName ?? '';
    final place = [
      p?.currentCity,
      p?.currentCountry,
    ].where((x) => x != null && x.isNotEmpty).join(', ');
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(height: 96, decoration: brandGradient(radius: 0)),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Transform.translate(
                      offset: const Offset(0, -34),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.cardTheme.color,
                        ),
                        child: CircleAvatar(
                          key: const Key('profilePhoto'),
                          radius: 42,
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: theme.colorScheme.onPrimary,
                          backgroundImage: photoUrl == null
                              ? null
                              : NetworkImage(photoUrl!),
                          child: photoUrl == null
                              ? Text(
                                  name.isEmpty
                                      ? '?'
                                      : name.characters.first.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w800,
                                  ),
                                )
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              key: const Key('profileName'),
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            if ((p?.headline ?? '').isNotEmpty)
                              Text(p!.headline!),
                            if (place.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.place_outlined, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      place,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            if (p?.isAlumni ?? false)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Chip(
                                  key: const Key('alumniBadge'),
                                  avatar: const Icon(
                                    Icons.verified,
                                    size: 18,
                                    color: Brand.gold,
                                  ),
                                  label: Text(l.alumniBadge),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Transform.translate(
                  offset: const Offset(0, -6),
                  child: ScoreRing(
                    value: score / 100,
                    label: '$score%',
                    size: 72,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Completeness extends StatelessWidget {
  const _Completeness({required this.score, required this.missing});
  final int score;
  final List<String> missing;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.pfCompleteness(score), key: const Key('completenessText')),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            key: const Key('completenessBar'),
            value: score / 100,
            minHeight: 8,
          ),
        ),
        if (missing.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(l.pfMissing),
          Wrap(
            spacing: 6, runSpacing: 6,
            children: [
              for (final m in missing)
                ActionChip(
                  key: Key('missing-$m'),
                  avatar: const Icon(Icons.add, size: 16),
                  label: Text(sectionTitle(l, m)),
                  onPressed: () => context.go('/profile/edit/${_route(m)}'),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

String _route(String code) => code == 'trainings' ? 'training' : code;

IconData _sectionIcon(String code) => switch (code) {
  'personal' => Icons.badge_outlined,
  'contact' => Icons.alternate_email,
  'objective' => Icons.flag_outlined,
  'education' => Icons.school_outlined,
  'employment' => Icons.work_outline,
  'training' => Icons.workspace_premium_outlined,
  'skills' => Icons.bolt_outlined,
  'languages' => Icons.translate,
  'projects' => Icons.code,
  'references' => Icons.groups_2_outlined,
  _ => Icons.description_outlined,
};

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.code, required this.bundle});
  final String code;
  final ProfileBundle bundle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lines = _lines(context, l);
    return HoverLift(
      child: Card(
        key: Key('card-$code'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconBadge(_sectionIcon(code), size: 38),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      sectionTitle(l, code),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    key: Key('edit-$code'),
                    tooltip: l.pfEdit,
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => context.go('/profile/edit/$code'),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 4),
                child: lines.isEmpty
                    ? Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          icon: const Icon(Icons.add, size: 18),
                          label: Text('${l.pfAddInfo} · ${l.pfNothingYet}'),
                          onPressed: () => context.go('/profile/edit/$code'),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final w in lines)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: w,
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _lines(BuildContext context, AppLocalizations l) {
    final p = bundle.profile;
    String join(Iterable<String?> parts) =>
        parts.where((s) => s != null && s.isNotEmpty).join(' · ');
    final sub = Theme.of(context).textTheme.bodySmall;
    Widget entry(String title, String? subtitle, {Widget? trailing}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6, right: 10),
          child: Icon(
            Icons.circle,
            size: 8,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              if (subtitle != null && subtitle.isNotEmpty)
                Text(subtitle, style: sub),
            ],
          ),
        ),
        ?trailing,
      ],
    );
    switch (code) {
      case 'personal':
        final t = join([p?.nationality, p?.gender, p?.bio]);
        return t.isEmpty ? [] : [Text(t)];
      case 'contact':
        final t = join([
          p?.contactEmail,
          p?.phone,
          p?.currentCity,
          p?.currentCountry,
        ]);
        final links = join([p?.linkedinUrl, p?.githubUrl, p?.portfolioUrl]);
        return [
          if (t.isNotEmpty) Text(t),
          if (links.isNotEmpty) Text(links, style: sub),
        ];
      case 'objective':
        return [
          if ((p?.objective ?? '').isNotEmpty) Text(p!.objective!),
          if ((p?.openTo ?? []).isNotEmpty)
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final o in p!.openTo)
                  Chip(label: Text(o), visualDensity: VisualDensity.compact),
              ],
            ),
        ];
      case 'education':
        return [
          for (final e in bundle.education)
            entry(
              join([e.degree, e.program]),
              e.institution,
              trailing: e.verified ? const VerifiedBadge() : null,
            ),
        ];
      case 'employment':
        return [
          for (final e in bundle.employment)
            entry(e.title ?? '', join([e.companyName, e.department])),
        ];
      case 'training':
        return [
          for (final t in bundle.trainings)
            entry(t.title ?? '', join([t.provider, t.year?.toString()])),
        ];
      case 'skills':
        return bundle.skills.isEmpty
            ? []
            : [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final u in bundle.skills)
                      Chip(
                        label: Text(
                          '${u.skill.name} · ${skillLevelText(l, SkillLevel.fromInt(u.level))}',
                        ),
                      ),
                  ],
                ),
              ];
      case 'languages':
        return [for (final x in bundle.languages) Text(x.name ?? '')];
      case 'projects':
        return [
          for (final x in bundle.projects)
            entry(x.title ?? '', x.year?.toString()),
        ];
      case 'references':
        return [
          for (final x in bundle.references)
            entry(x.name ?? '', x.organization),
        ];
      case 'cv':
        return [
          if (p?.cvFileId != null)
            Row(
              children: [
                const Icon(Icons.check_circle, size: 18, color: Colors.green),
                const SizedBox(width: 6),
                Text(l.pfCvHave),
              ],
            ),
        ];
    }
    return [];
  }
}
