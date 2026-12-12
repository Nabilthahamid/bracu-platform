import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/mentor_controllers.dart';
import '../models/mentor_models.dart';
import 'mentor_text.dart';

/// Asks for an optional hello and returns it (an empty string is fine), or null if cancelled.
Future<String?> showAskMentorDialog(BuildContext context, String name) =>
    showDialog<String>(
      context: context,
      builder: (_) => _AskDialog(name: name),
    );

class _AskDialog extends StatefulWidget {
  const _AskDialog({required this.name});
  final String name;

  @override
  State<_AskDialog> createState() => _AskDialogState();
}

class _AskDialogState extends State<_AskDialog> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.mnAskTitle(widget.name)),
      content: TextField(
        key: const Key('mnMessage'),
        controller: _text,
        maxLength: 500,
        maxLines: 4,
        decoration: InputDecoration(hintText: l.mnMessageHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.mnCancel),
        ),
        FilledButton(
          key: const Key('mnSend'),
          onPressed: () => Navigator.of(context).pop(_text.text),
          child: Text(l.mnSend),
        ),
      ],
    );
  }
}

/// A form for one goal. It closes itself once the server has saved the goal.
Future<void> showAddGoalDialog(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const _GoalDialog());

class _GoalDialog extends ConsumerStatefulWidget {
  const _GoalDialog();

  @override
  ConsumerState<_GoalDialog> createState() => _GoalDialogState();
}

class _GoalDialogState extends ConsumerState<_GoalDialog> {
  final _text = TextEditingController();
  GoalType _type = GoalType.softwareJob;
  DateTime? _date;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _date ?? now.add(const Duration(days: 90)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 3650)),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _save() async {
    final ok = await ref
        .read(mentorsControllerProvider.notifier)
        .addGoal(_type, _text.text, _date);
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(mentorsControllerProvider);
    final busy = s.busyId == 'goal';
    return AlertDialog(
      title: Text(l.mnAddGoal),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<GoalType>(
              key: const Key('mnGoalType'),
              initialValue: _type,
              decoration: InputDecoration(labelText: l.mnGoalType),
              items: [
                for (final t in GoalType.values)
                  DropdownMenuItem(value: t, child: Text(goalTypeText(l, t))),
              ],
              onChanged: (v) => setState(() => _type = v ?? _type),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('mnGoalText'),
              controller: _text,
              maxLength: 255,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l.mnGoalHint,
                errorText: s.issues.contains(GoalIssue.text)
                    ? l.mnErrGoalText
                    : null,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const Key('mnGoalDate'),
              icon: const Icon(Icons.event),
              onPressed: _pick,
              label: Text(
                _date == null
                    ? l.mnGoalDate
                    : DateFormat.yMMMd().format(_date!),
              ),
            ),
            if (s.issues.contains(GoalIssue.date))
              Text(
                l.mnErrGoalDate,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (s.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  mentorErrorText(l, s.error!),
                  key: const Key('mnGoalError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.mnCancel),
        ),
        FilledButton(
          key: const Key('mnGoalSave'),
          onPressed: busy ? null : _save,
          child: Text(l.mnSave),
        ),
      ],
    );
  }
}
