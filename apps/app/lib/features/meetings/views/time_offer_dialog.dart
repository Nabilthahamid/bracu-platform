import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/meeting_models.dart';

/// Asks for a date, a time, a length and an optional note, and returns the offer (or null).
Future<TimeOffer?> showTimeOfferDialog(BuildContext context) =>
    showDialog<TimeOffer>(
      context: context,
      builder: (_) => const _TimeOfferDialog(),
    );

class _TimeOfferDialog extends StatefulWidget {
  const _TimeOfferDialog();

  @override
  State<_TimeOfferDialog> createState() => _TimeOfferDialogState();
}

class _TimeOfferDialogState extends State<_TimeOfferDialog> {
  final _note = TextEditingController();
  DateTime? _when;
  int _minutes = 30;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _when ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
    );
    if (d == null || !mounted) return;
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 17, minute: 0),
    );
    if (t == null) return;
    setState(() => _when = DateTime(d.year, d.month, d.day, t.hour, t.minute));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l.mtOfferTime),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OutlinedButton.icon(
              key: const Key('mtPickTime'),
              icon: const Icon(Icons.event),
              onPressed: _pick,
              label: Text(
                _when == null
                    ? l.mtPickDate
                    : DateFormat.yMMMEd().add_jm().format(_when!),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              key: const Key('mtMinutes'),
              initialValue: _minutes,
              decoration: InputDecoration(labelText: l.mtDuration),
              items: [
                for (final m in const [15, 30, 45, 60, 90, 120])
                  DropdownMenuItem(value: m, child: Text(l.mtMinutes(m))),
              ],
              onChanged: (v) => setState(() => _minutes = v ?? _minutes),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('mtTimeNote'),
              controller: _note,
              maxLength: 300,
              decoration: InputDecoration(labelText: l.mtTimeNote),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.mtDialogCancel),
        ),
        FilledButton(
          key: const Key('mtOfferSend'),
          onPressed: _when == null
              ? null
              : () => Navigator.pop(
                  context,
                  TimeOffer(
                    startsAt: _when!,
                    durationMin: _minutes,
                    note: _note.text,
                  ),
                ),
          child: Text(l.mtOfferSend),
        ),
      ],
    );
  }
}
