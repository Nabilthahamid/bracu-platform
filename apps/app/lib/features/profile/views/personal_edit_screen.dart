import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';
import '../models/field_visibility.dart';
import '../models/profile.dart';
import 'section_scaffold.dart';
import 'visibility_picker.dart';

const _bloodGroups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
const _genders = ['female', 'male', 'other'];

/// Section 1: personal details. Date of birth, gender, nationality, religion and blood group
/// are optional, and each has its own visibility setting (members only unless you change it).
class PersonalEditScreen extends ConsumerStatefulWidget {
  const PersonalEditScreen({super.key});

  @override
  ConsumerState<PersonalEditScreen> createState() => _PersonalEditScreenState();
}

class _PersonalEditScreenState extends ConsumerState<PersonalEditScreen> {
  final _name = TextEditingController();
  final _headline = TextEditingController();
  final _nationality = TextEditingController();
  final _religion = TextEditingController();
  final _bio = TextEditingController();
  DateTime? _dob;
  String? _gender;
  String? _blood;
  final _levels = <String, FieldLevel>{};
  bool _filled = false;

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
    for (final c in [_name, _headline, _nationality, _religion, _bio]) {
      c.dispose();
    }
    super.dispose();
  }

  void _fill() {
    final b = ref.read(profileControllerProvider).bundle;
    if (_filled || b == null) return;
    _filled = true;
    final p = b.profile ?? const Profile(userId: '');
    _name.text = p.fullName ?? '';
    _headline.text = p.headline ?? '';
    _nationality.text = p.nationality ?? '';
    _religion.text = p.religion ?? '';
    _bio.text = p.bio ?? '';
    _dob = p.dateOfBirth;
    _gender = _genders.contains(p.gender) ? p.gender : null;
    _blood = _bloodGroups.contains(p.bloodGroup) ? p.bloodGroup : null;
    _levels.addAll(b.visibility);
  }

  FieldLevel _level(String f) => _levels[f] ?? FieldLevel.members;

  Future<void> _save() async {
    final c = ref.read(profileControllerProvider.notifier);
    final ok = await c.savePersonal(
      fullName: _name.text,
      headline: _headline.text,
      dateOfBirth: _dob,
      gender: _gender,
      nationality: _nationality.text,
      religion: _religion.text,
      bloodGroup: _blood,
      bio: _bio.text,
    );
    if (ok) {
      await c.saveVisibility({
        for (final f in const [
          'date_of_birth',
          'gender',
          'nationality',
          'religion',
          'blood_group',
        ])
          f: _level(f),
      });
    }
  }

  Future<void> _changePhoto() async {
    final file = await ref
        .read(filePickerServiceProvider)
        .pickDocument(extensions: const ['png', 'jpg', 'jpeg']);
    if (file != null) {
      await ref.read(profileControllerProvider.notifier).uploadPhoto(file);
    }
  }

  Widget _row(String field, Widget input) => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Expanded(child: input),
      const SizedBox(width: 8),
      VisibilityPicker(
        field: field,
        value: _level(field),
        onChanged: (v) => setState(() => _levels[field] = v),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    _fill();
    return SectionScaffold(
      title: l.pfSecPersonal,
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
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              key: const Key('changePhoto'),
              onPressed: _changePhoto,
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l.pfChangePhoto),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('fullName'),
            controller: _name,
            decoration: InputDecoration(labelText: l.pfFullName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('headline'),
            controller: _headline,
            maxLength: 120,
            decoration: InputDecoration(labelText: l.headlineLabel),
          ),
          const SizedBox(height: 12),
          _row(
            'date_of_birth',
            OutlinedButton(
              key: const Key('dobButton'),
              onPressed: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: _dob ?? DateTime(2002),
                  firstDate: DateTime(1940),
                  lastDate: DateTime.now(),
                );
                if (d != null) setState(() => _dob = d);
              },
              child: Text(
                _dob == null
                    ? l.pfDob
                    : '${l.pfDob}: ${DateFormat.yMMMd().format(_dob!)}',
              ),
            ),
          ),
          const SizedBox(height: 12),
          _row(
            'gender',
            DropdownButton<String?>(
              key: const Key('gender'),
              isExpanded: true,
              hint: Text(l.pfGender),
              value: _gender,
              items: [
                for (final g in _genders)
                  DropdownMenuItem(
                    value: g,
                    child: Text(switch (g) {
                      'female' => l.pfGenderFemale,
                      'male' => l.pfGenderMale,
                      _ => l.pfGenderOther,
                    }),
                  ),
              ],
              onChanged: (v) => setState(() => _gender = v),
            ),
          ),
          const SizedBox(height: 12),
          _row(
            'nationality',
            TextField(
              key: const Key('nationality'),
              controller: _nationality,
              decoration: InputDecoration(labelText: l.pfNationality),
            ),
          ),
          const SizedBox(height: 12),
          _row(
            'religion',
            TextField(
              key: const Key('religion'),
              controller: _religion,
              decoration: InputDecoration(labelText: l.pfReligion),
            ),
          ),
          const SizedBox(height: 12),
          _row(
            'blood_group',
            DropdownButton<String?>(
              key: const Key('bloodGroup'),
              isExpanded: true,
              hint: Text(l.pfBloodGroup),
              value: _blood,
              items: [
                for (final b in _bloodGroups)
                  DropdownMenuItem(value: b, child: Text(b)),
              ],
              onChanged: (v) => setState(() => _blood = v),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            key: const Key('bio'),
            controller: _bio,
            minLines: 3,
            maxLines: 6,
            maxLength: 500,
            decoration: InputDecoration(labelText: l.pfBio),
          ),
          const SizedBox(height: 8),
          FilledButton(
            key: const Key('savePersonal'),
            onPressed: state.saving ? null : _save,
            child: Text(l.saveButton),
          ),
        ],
      ],
    );
  }
}
