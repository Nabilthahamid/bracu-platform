import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/education_controller.dart';
import '../models/education.dart';
import 'form_actions.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';
import 'verified_badge.dart';

/// Section 4: academic qualifications. BRAC University entries show the verified badge
/// once OCSAR staff verify them; the app cannot set that mark.
class EducationEditScreen extends StatelessWidget {
  const EducationEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<Education>(
      title: l.pfSecEducation,
      provider: educationControllerProvider,
      itemTitle: (e) => [e.degree, e.program].where((s) => (s ?? '').isNotEmpty).join(' · '),
      itemSubtitle: (e) {
        final result = e.resultKind == 'cgpa' && e.cgpa != null
            ? 'CGPA ${e.cgpa}/${e.cgpaScale}'
            : e.resultClass;
        final year = e.isOngoing ? l.pfOngoing : (e.endYear?.toString());
        return [e.institution, result, year]
            .where((s) => s != null && s.isNotEmpty)
            .join(' · ');
      },
      itemBadge: (e) => e.verified ? const VerifiedBadge() : null,
      openForm: (context, existing) =>
          showFormDialog(context, _EducationForm(existing: existing)),
    );
  }
}

class _EducationForm extends ConsumerStatefulWidget {
  const _EducationForm({this.existing});
  final Education? existing;

  @override
  ConsumerState<_EducationForm> createState() => _EducationFormState();
}

class _EducationFormState extends ConsumerState<_EducationForm> {
  late final _degree = TextEditingController(text: widget.existing?.degree);
  late final _program = TextEditingController(text: widget.existing?.program);
  late final _institution = TextEditingController(
    text: widget.existing?.institution ?? '',
  );
  late final _year = TextEditingController(
    text: widget.existing?.endYear?.toString() ?? '',
  );
  late final _cgpa = TextEditingController(
    text: widget.existing?.cgpa?.toString() ?? '',
  );
  late final _class = TextEditingController(text: widget.existing?.resultClass);
  late String _kind = widget.existing?.resultKind ?? 'cgpa';
  late double _scale = widget.existing?.cgpaScale ?? 4.0;
  late bool _ongoing = widget.existing?.isOngoing ?? false;

  @override
  void dispose() {
    for (final c in [_degree, _program, _institution, _year, _cgpa, _class]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final ok = await ref
        .read(educationControllerProvider.notifier)
        .save(
          Education(
            id: widget.existing?.id,
            degree: _degree.text,
            program: _program.text,
            institution: _institution.text,
            endYear: parseInt(_year.text),
            isOngoing: _ongoing,
            resultKind: _kind,
            cgpa: double.tryParse(_cgpa.text.trim()),
            cgpaScale: _scale,
            resultClass: _class.text,
          ),
        );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(educationControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('eduDegree'),
            controller: _degree,
            decoration: InputDecoration(labelText: l.pfEduDegree),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('eduProgram'),
            controller: _program,
            decoration: InputDecoration(labelText: l.pfEduProgram),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('eduInstitution'),
            controller: _institution,
            decoration: InputDecoration(labelText: l.pfEduInstitution),
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            key: const Key('eduKind'),
            segments: [
              ButtonSegment(value: 'cgpa', label: Text(l.pfEduCgpa)),
              ButtonSegment(value: 'class', label: Text(l.pfEduClass)),
            ],
            selected: {_kind},
            onSelectionChanged: (s) => setState(() => _kind = s.first),
          ),
          if (_kind == 'cgpa')
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('eduCgpa'),
                    controller: _cgpa,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(labelText: l.pfEduCgpa),
                  ),
                ),
                const SizedBox(width: 12),
                DropdownButton<double>(
                  key: const Key('eduScale'),
                  value: _scale,
                  items: const [
                    DropdownMenuItem(value: 4.0, child: Text('/ 4.0')),
                    DropdownMenuItem(value: 5.0, child: Text('/ 5.0')),
                  ],
                  onChanged: (v) => setState(() => _scale = v ?? 4.0),
                ),
              ],
            )
          else
            TextField(
              key: const Key('eduClassField'),
              controller: _class,
              decoration: InputDecoration(labelText: l.pfEduClass),
            ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('eduYear'),
            controller: _year,
            keyboardType: TextInputType.number,
            enabled: !_ongoing,
            decoration: InputDecoration(labelText: l.pfEduPassingYear),
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            key: const Key('eduOngoing'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(l.pfOngoing),
            value: _ongoing,
            onChanged: (v) => setState(() => _ongoing = v ?? false),
          ),
          const SizedBox(height: 12),
          Text(l.pfEduVerifyNote, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
