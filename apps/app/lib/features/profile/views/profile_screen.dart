import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/failure_text.dart';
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

/// "My profile": the photo, name and completeness bar, then an expandable card for each
/// of the 11 sections with an edit icon. A View talks only to its controllers.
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
      ),
      body: state.loading && bundle == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (state.failure != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          dataFailureText(l, state.failure!),
                          key: const Key('profileFailure'),
                          style: TextStyle(color: Theme.of(context).colorScheme.error),
                        ),
                      ),
                    if (bundle != null) ...[
                      _Header(bundle: bundle, photoUrl: state.photoUrl),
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
                      for (final code in profileSections)
                        _SectionCard(code: code, bundle: bundle),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.bundle, required this.photoUrl});
  final ProfileBundle bundle;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = bundle.profile;
    final name = p?.fullName ?? '';
    return Row(
      children: [
        CircleAvatar(
          key: const Key('profilePhoto'),
          radius: 36,
          backgroundImage: photoUrl == null ? null : NetworkImage(photoUrl!),
          child: photoUrl == null
              ? Text(name.isEmpty ? '?' : name.characters.first.toUpperCase())
              : null,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                key: const Key('profileName'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              if ((p?.headline ?? '').isNotEmpty) Text(p!.headline!),
              if (p?.isAlumni ?? false)
                Chip(
                  key: const Key('alumniBadge'),
                  avatar: const Icon(Icons.verified, size: 18),
                  label: Text(l.alumniBadge),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ),
      ],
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
        LinearProgressIndicator(
          key: const Key('completenessBar'),
          value: score / 100,
          minHeight: 8,
        ),
        if (missing.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(l.pfMissing),
          Wrap(
            spacing: 6,
            children: [
              for (final m in missing)
                ActionChip(
                  key: Key('missing-$m'),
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

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.code, required this.bundle});
  final String code;
  final ProfileBundle bundle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lines = _lines(l);
    return Card(
      child: ExpansionTile(
        key: Key('card-$code'),
        title: Text(sectionTitle(l, code)),
        subtitle: lines.isEmpty ? Text(l.pfNothingYet) : null,
        trailing: IconButton(
          key: Key('edit-$code'),
          tooltip: l.pfEdit,
          icon: const Icon(Icons.edit_outlined),
          onPressed: () => context.go('/profile/edit/$code'),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        expandedAlignment: Alignment.centerLeft,
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final w in lines) Padding(padding: const EdgeInsets.only(bottom: 4), child: w),
        ],
      ),
    );
  }

  List<Widget> _lines(AppLocalizations l) {
    final p = bundle.profile;
    String join(Iterable<String?> parts) =>
        parts.where((s) => s != null && s.isNotEmpty).join(' · ');
    switch (code) {
      case 'personal':
        final t = join([p?.nationality, p?.gender, p?.bio]);
        return t.isEmpty ? [] : [Text(t)];
      case 'contact':
        final t = join([p?.contactEmail, p?.phone, p?.currentCity, p?.currentCountry]);
        final links = join([p?.linkedinUrl, p?.githubUrl, p?.portfolioUrl]);
        return [if (t.isNotEmpty) Text(t), if (links.isNotEmpty) Text(links)];
      case 'objective':
        return [
          if ((p?.objective ?? '').isNotEmpty) Text(p!.objective!),
          if ((p?.openTo ?? []).isNotEmpty) Text(p!.openTo.join(', ')),
        ];
      case 'education':
        return [
          for (final e in bundle.education)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(join([e.degree, e.program, e.institution])),
                if (e.verified) const VerifiedBadge(),
              ],
            ),
        ];
      case 'employment':
        return [
          for (final e in bundle.employment)
            Text(join([e.title, e.companyName, e.department])),
        ];
      case 'training':
        return [
          for (final t in bundle.trainings) Text(join([t.title, t.provider, t.year?.toString()])),
        ];
      case 'skills':
        return [
          for (final u in bundle.skills)
            Text('${u.skill.name} · ${skillLevelText(l, SkillLevel.fromInt(u.level))}'),
        ];
      case 'languages':
        return [for (final x in bundle.languages) Text(x.name ?? '')];
      case 'projects':
        return [for (final x in bundle.projects) Text(join([x.title, x.year?.toString()]))];
      case 'references':
        return [for (final x in bundle.references) Text(join([x.name, x.organization]))];
      case 'cv':
        return [if (p?.cvFileId != null) Text(l.pfCvHave)];
    }
    return [];
  }
}
