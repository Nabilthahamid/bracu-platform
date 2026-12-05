import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';
import '../models/profile_models.dart';
import 'education_section.dart';
import 'profile_messages.dart';
import 'skills_section.dart';
import 'work_section.dart';

/// "My profile": the edit form plus education, work and skills.
/// A View talks only to its controller; it never touches Supabase.
class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  final _headline = TextEditingController();
  final _bio = TextEditingController();
  final _batch = TextEditingController();
  final _city = TextEditingController();
  final _country = TextEditingController();
  final _linkedin = TextEditingController();
  final _github = TextEditingController();
  ProfileVisibility _visibility = ProfileVisibility.bracuOnly;
  bool _filled = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(profileControllerProvider.notifier).load());
  }

  @override
  void dispose() {
    for (final c in [
      _headline,
      _bio,
      _batch,
      _city,
      _country,
      _linkedin,
      _github,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill(Profile? p) {
    if (_filled || p == null) return;
    _filled = true;
    _headline.text = p.headline ?? '';
    _bio.text = p.bio ?? '';
    _batch.text = p.batchYear?.toString() ?? '';
    _city.text = p.currentCity ?? '';
    _country.text = p.currentCountry ?? '';
    _linkedin.text = p.linkedinUrl ?? '';
    _github.text = p.githubUrl ?? '';
    _visibility = p.visibility;
  }

  void _save() {
    ref
        .read(profileControllerProvider.notifier)
        .save(
          headline: _headline.text,
          bio: _bio.text,
          batchYear: int.tryParse(_batch.text.trim()),
          city: _city.text,
          country: _country.text,
          linkedin: _linkedin.text,
          github: _github.text,
          visibility: _visibility,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    _fill(state.profile);

    return Scaffold(
      appBar: AppBar(title: Text(l.profileTitle)),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        key: const Key('importResumeButton'),
                        onPressed: () => context.go('/profile/resume'),
                        icon: const Icon(Icons.upload_file),
                        label: Text(l.importResumeButton),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (state.profile?.isAlumni ?? false)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Chip(
                          key: const Key('alumniBadge'),
                          avatar: const Icon(Icons.verified, size: 18),
                          label: Text(l.alumniBadge),
                        ),
                      ),
                    TextField(
                      key: const Key('headlineField'),
                      controller: _headline,
                      decoration: InputDecoration(labelText: l.headlineLabel),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bioField'),
                      controller: _bio,
                      maxLines: 4,
                      decoration: InputDecoration(labelText: l.bioLabel),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('batchField'),
                      controller: _batch,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: l.batchYearLabel),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _city,
                            decoration: InputDecoration(labelText: l.cityLabel),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _country,
                            decoration: InputDecoration(
                              labelText: l.countryLabel,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('linkedinField'),
                      controller: _linkedin,
                      keyboardType: TextInputType.url,
                      decoration: InputDecoration(labelText: l.linkedinLabel),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('githubField'),
                      controller: _github,
                      keyboardType: TextInputType.url,
                      decoration: InputDecoration(labelText: l.githubLabel),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<ProfileVisibility>(
                      key: const Key('visibilityField'),
                      initialValue: _visibility,
                      decoration: InputDecoration(
                        labelText: l.visibilityLabel,
                        helperText: l.visibilityHelp,
                        helperMaxLines: 2,
                      ),
                      items: [
                        for (final v in ProfileVisibility.values)
                          DropdownMenuItem(
                            value: v,
                            child: Text(visibilityText(l, v)),
                          ),
                      ],
                      onChanged: (v) =>
                          setState(() => _visibility = v ?? _visibility),
                    ),
                    const SizedBox(height: 16),
                    if (state.fieldError != null)
                      Text(
                        fieldErrorText(l, state.fieldError!),
                        key: const Key('profileError'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    if (state.failure != null)
                      Text(
                        dataFailureText(l, state.failure!),
                        key: const Key('profileFailure'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    if (state.saved)
                      Text(l.savedMessage, key: const Key('profileSaved')),
                    const SizedBox(height: 8),
                    FilledButton(
                      key: const Key('saveProfileButton'),
                      onPressed: state.saving ? null : _save,
                      child: Text(l.saveButton),
                    ),
                    const Divider(height: 40),
                    const EducationSection(),
                    const Divider(height: 40),
                    const WorkSection(),
                    const Divider(height: 40),
                    const SkillsSection(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
    );
  }
}
