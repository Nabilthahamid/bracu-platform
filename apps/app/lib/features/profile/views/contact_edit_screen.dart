import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';
import '../models/field_visibility.dart';
import '../models/profile.dart';
import 'section_scaffold.dart';
import 'visibility_picker.dart';

/// Section 2: contact. Every field has its own visibility (public, members only or hidden).
/// Links must start with https. The setting at the bottom decides who can see the whole
/// profile at all.
class ContactEditScreen extends ConsumerStatefulWidget {
  const ContactEditScreen({super.key});

  @override
  ConsumerState<ContactEditScreen> createState() => _ContactEditScreenState();
}

class _ContactEditScreenState extends ConsumerState<ContactEditScreen> {
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  final _country = TextEditingController();
  final _linkedin = TextEditingController();
  final _github = TextEditingController();
  final _portfolio = TextEditingController();
  final _levels = <String, FieldLevel>{};
  ProfileVisibility _whole = ProfileVisibility.bracuOnly;
  bool _filled = false;

  static const _fields = [
    'contact_email',
    'phone',
    'city',
    'country',
    'linkedin_url',
    'github_url',
    'portfolio_url',
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final c = ref.read(profileControllerProvider.notifier);
      c.clearMessages();
      if (ref.read(profileControllerProvider).bundle == null) c.load();
    });
  }

  @override
  void dispose() {
    for (final c in [_email, _phone, _city, _country, _linkedin, _github, _portfolio]) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill() {
    final b = ref.read(profileControllerProvider).bundle;
    if (_filled || b == null) return;
    _filled = true;
    final p = b.profile ?? const Profile(userId: '');
    _email.text = p.contactEmail ?? '';
    _phone.text = p.phone ?? '';
    _city.text = p.currentCity ?? '';
    _country.text = p.currentCountry ?? '';
    _linkedin.text = p.linkedinUrl ?? '';
    _github.text = p.githubUrl ?? '';
    _portfolio.text = p.portfolioUrl ?? '';
    _whole = p.visibility;
    _levels.addAll(b.visibility);
  }

  FieldLevel _level(String f) => _levels[f] ?? FieldLevel.members;

  Future<void> _save() async {
    final c = ref.read(profileControllerProvider.notifier);
    final ok = await c.saveContact(
      contactEmail: _email.text,
      phone: _phone.text,
      city: _city.text,
      country: _country.text,
      linkedin: _linkedin.text,
      github: _github.text,
      portfolio: _portfolio.text,
    );
    if (ok) {
      await c.saveVisibility({for (final f in _fields) f: _level(f)}, profile: _whole);
    }
  }

  Widget _row(String field, String key, TextEditingController c, String label,
      {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              key: Key(key),
              controller: c,
              keyboardType: type,
              decoration: InputDecoration(labelText: label),
            ),
          ),
          const SizedBox(width: 8),
          VisibilityPicker(
            field: field,
            value: _level(field),
            onChanged: (v) => setState(() => _levels[field] = v),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    _fill();
    return SectionScaffold(
      title: l.pfSecContact,
      onBack: () => context.go('/profile'),
      children: [
        if (state.bundle == null && state.loading)
          const Center(child: CircularProgressIndicator())
        else ...[
          SectionMessages(
            saved: state.saved,
            fieldError: state.fieldError,
            failure: state.failure,
          ),
          const SizedBox(height: 12),
          _row('contact_email', 'contactEmail', _email, l.pfContactEmail,
              type: TextInputType.emailAddress),
          const SizedBox(height: 12),
          _row('phone', 'phone', _phone, l.pfPhone, type: TextInputType.phone),
          const SizedBox(height: 12),
          _row('city', 'city', _city, l.cityLabel),
          const SizedBox(height: 12),
          _row('country', 'country', _country, l.countryLabel),
          const SizedBox(height: 12),
          _row('linkedin_url', 'linkedin', _linkedin, l.pfLinkedin, type: TextInputType.url),
          const SizedBox(height: 12),
          _row('github_url', 'github', _github, l.pfGithub, type: TextInputType.url),
          const SizedBox(height: 12),
          _row('portfolio_url', 'portfolio', _portfolio, l.pfPortfolio, type: TextInputType.url),
          const SizedBox(height: 12),
          Text(l.pfLinksHttps, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          Text(l.visibilityLabel, style: Theme.of(context).textTheme.titleSmall),
          DropdownButton<ProfileVisibility>(
            key: const Key('wholeVisibility'),
            value: _whole,
            items: [
              DropdownMenuItem(
                value: ProfileVisibility.public,
                child: Text(l.visibilityPublic),
              ),
              DropdownMenuItem(
                value: ProfileVisibility.bracuOnly,
                child: Text(l.visibilityBracuOnly),
              ),
              DropdownMenuItem(
                value: ProfileVisibility.private,
                child: Text(l.visibilityPrivate),
              ),
            ],
            onChanged: (v) => setState(() => _whole = v ?? _whole),
          ),
          Text(l.visibilityHelp, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          FilledButton(
            key: const Key('saveContact'),
            onPressed: state.saving ? null : _save,
            child: Text(l.saveButton),
          ),
        ],
      ],
    );
  }
}
