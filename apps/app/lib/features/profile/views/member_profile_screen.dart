import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/member_profile_controller.dart';
import '../models/profile_bundle.dart';
import '../models/skill.dart';
import 'profile_error_text.dart';
import 'verified_badge.dart';

/// Another member's profile. The server has already removed everything they marked hidden
/// (and never sends references or a CV), so a null field is simply not drawn.
class MemberProfileScreen extends ConsumerStatefulWidget {
  const MemberProfileScreen({super.key, required this.userId});
  final String userId;

  @override
  ConsumerState<MemberProfileScreen> createState() => _MemberProfileScreenState();
}

class _MemberProfileScreenState extends ConsumerState<MemberProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(memberProfileControllerProvider(widget.userId).notifier).load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(memberProfileControllerProvider(widget.userId));
    return Scaffold(
      appBar: AppBar(
        title: Text(l.pfMemberTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : state.bundle == null
          ? Center(
              child: Text(
                dataFailureText(l, state.failure ?? DataFailure.notFound),
                key: const Key('memberError'),
              ),
            )
          : _Body(bundle: state.bundle!),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.bundle});
  final ProfileBundle bundle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = bundle.profile!;
    Widget field(String key, String label, String? value) => value == null || value.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text('$label: $value', key: Key(key)),
          );
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              p.fullName ?? '',
              key: const Key('memberName'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if ((p.headline ?? '').isNotEmpty) Text(p.headline!),
            if (p.isAlumni)
              Chip(label: Text(l.alumniBadge), visualDensity: VisualDensity.compact),
            const SizedBox(height: 12),
            if ((p.bio ?? '').isNotEmpty) Text(p.bio!, key: const Key('memberBio')),
            if ((p.objective ?? '').isNotEmpty) Text(p.objective!),
            const SizedBox(height: 12),
            field('memberEmail', l.pfContactEmail, p.contactEmail),
            field('memberPhone', l.pfPhone, p.phone),
            field('memberCity', l.cityLabel, p.currentCity),
            field('memberCountry', l.countryLabel, p.currentCountry),
            field('memberLinkedin', l.pfLinkedin, p.linkedinUrl),
            field('memberGithub', l.pfGithub, p.githubUrl),
            field('memberPortfolio', l.pfPortfolio, p.portfolioUrl),
            field(
              'memberDob',
              l.pfDob,
              p.dateOfBirth == null ? null : DateFormat.yMMMd().format(p.dateOfBirth!),
            ),
            field('memberGender', l.pfGender, p.gender),
            field('memberNationality', l.pfNationality, p.nationality),
            field('memberReligion', l.pfReligion, p.religion),
            field('memberBlood', l.pfBloodGroup, p.bloodGroup),
            if (bundle.education.isNotEmpty) ...[
              const Divider(),
              Text(l.pfSecEducation, style: Theme.of(context).textTheme.titleSmall),
              for (final e in bundle.education)
                ListTile(
                  title: Text([e.degree, e.program].where((s) => (s ?? '').isNotEmpty).join(' · ')),
                  subtitle: Text(e.institution ?? ''),
                  trailing: e.verified ? const VerifiedBadge() : null,
                ),
            ],
            if (bundle.employment.isNotEmpty) ...[
              const Divider(),
              Text(l.pfSecEmployment, style: Theme.of(context).textTheme.titleSmall),
              for (final e in bundle.employment)
                ListTile(title: Text(e.title ?? ''), subtitle: Text(e.companyName ?? '')),
            ],
            if (bundle.skills.isNotEmpty) ...[
              const Divider(),
              Text(l.pfSecSkills, style: Theme.of(context).textTheme.titleSmall),
              Wrap(
                spacing: 6, runSpacing: 6,
                children: [
                  for (final u in bundle.skills)
                    Chip(
                      label: Text(
                        '${u.skill.name} · ${skillLevelText(l, SkillLevel.fromInt(u.level))}',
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
