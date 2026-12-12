import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/employment_controller.dart';
import '../models/employment.dart';
import 'form_actions.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';

String _month(DateTime? d) => d == null ? '' : DateFormat.yMMM().format(d);

/// Section 6: employment history.
class EmploymentEditScreen extends StatelessWidget {
  const EmploymentEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<Employment>(
      title: l.pfSecEmployment,
      provider: employmentControllerProvider,
      itemTitle: (e) => [e.title, e.companyName].where((s) => (s ?? '').isNotEmpty).join(' · '),
      itemSubtitle: (e) {
        final end = e.isCurrent ? l.pfCurrentlyWorking : _month(e.endDate);
        return [e.department, '${_month(e.startDate)} – $end']
            .where((s) => s != null && s.trim().isNotEmpty && s.trim() != '–')
            .join(' · ');
      },
      openForm: (context, existing) =>
          showFormDialog(context, _EmploymentForm(existing: existing)),
    );
  }
}

class _EmploymentForm extends ConsumerStatefulWidget {
  const _EmploymentForm({this.existing});
  final Employment? existing;

  @override
  ConsumerState<_EmploymentForm> createState() => _EmploymentFormState();
}

class _EmploymentFormState extends ConsumerState<_EmploymentForm> {
  late final _company = TextEditingController(text: widget.existing?.companyName);
  late final _position = TextEditingController(text: widget.existing?.title);
  late final _department = TextEditingController(text: widget.existing?.department);
  late final _duties = TextEditingController(text: widget.existing?.description);
  late DateTime? _start = widget.existing?.startDate;
  late DateTime? _end = widget.existing?.endDate;
  late bool _current = widget.existing?.isCurrent ?? false;

  @override
  void dispose() {
    for (final c in [_company, _position, _department, _duties]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime? initial) => showDatePicker(
    context: context,
    initialDate: initial ?? DateTime.now(),
    firstDate: DateTime(1960),
    lastDate: DateTime.now().add(const Duration(days: 365)),
  );

  Future<void> _save() async {
    final ok = await ref
        .read(employmentControllerProvider.notifier)
        .save(
          Employment(
            id: widget.existing?.id,
            companyName: _company.text,
            title: _position.text,
            department: _department.text,
            startDate: _start,
            endDate: _current ? null : _end,
            isCurrent: _current,
            description: _duties.text,
          ),
        );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(employmentControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('jobCompany'),
            controller: _company,
            decoration: InputDecoration(labelText: l.pfJobCompany),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('jobPosition'),
            controller: _position,
            decoration: InputDecoration(labelText: l.pfJobPosition),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('jobDepartment'),
            controller: _department,
            decoration: InputDecoration(labelText: l.pfJobDepartment),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  key: const Key('jobStart'),
                  onPressed: () async {
                    final d = await _pick(_start);
                    if (d != null) setState(() => _start = d);
                  },
                  child: Text(_start == null ? l.pfJobStart : _month(_start)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  key: const Key('jobEnd'),
                  onPressed: _current
                      ? null
                      : () async {
                          final d = await _pick(_end);
                          if (d != null) setState(() => _end = d);
                        },
                  child: Text(_end == null ? l.pfJobEnd : _month(_end)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            key: const Key('jobCurrent'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(l.pfCurrentlyWorking),
            value: _current,
            onChanged: (v) => setState(() => _current = v ?? false),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('jobDuties'),
            controller: _duties,
            minLines: 3,
            maxLines: 6,
            maxLength: 500,
            decoration: InputDecoration(labelText: l.pfJobDuties),
          ),
          const SizedBox(height: 12),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
