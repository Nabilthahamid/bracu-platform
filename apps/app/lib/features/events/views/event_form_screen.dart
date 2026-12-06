import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/events_controllers.dart';
import '../models/event_models.dart';

/// Staff only: create an event.
class EventFormScreen extends ConsumerStatefulWidget {
  const EventFormScreen({super.key});

  @override
  ConsumerState<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends ConsumerState<EventFormScreen> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _venue = TextEditingController();
  final _city = TextEditingController();
  final _url = TextEditingController();
  final _cap = TextEditingController();
  DateTime? _start;
  DateTime? _end;

  @override
  void dispose() {
    for (final c in [_title, _desc, _venue, _city, _url, _cap]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime? current) async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: current ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 730)),
    );
    if (d == null || !mounted) return null;
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 18, minute: 0),
    );
    if (t == null) return null;
    return DateTime(d.year, d.month, d.day, t.hour, t.minute);
  }

  EventDraft get _draft => EventDraft(
    title: _title.text,
    description: _desc.text,
    venue: _venue.text,
    city: _city.text,
    url: _url.text,
    capacity: _cap.text.trim().isEmpty
        ? null
        : int.tryParse(_cap.text.trim()) ?? 0,
    startsAt: _start,
    endsAt: _end,
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(eventFormControllerProvider);
    final fmt = DateFormat.yMMMEd().add_jm();
    String issue(EventIssue i) => switch (i) {
      EventIssue.title => l.evIssueTitle,
      EventIssue.time => l.evIssueTime,
      EventIssue.capacity => l.evIssueCapacity,
      EventIssue.link => l.evIssueLink,
    };
    return StaffGate(
      title: l.evFormTitle,
      onStaff: (_) {},
      child: SingleChildScrollView(
        child: PageBody(
          maxWidth: 640,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldTitle'),
                controller: _title,
                decoration: InputDecoration(labelText: l.evFieldTitle),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldDesc'),
                controller: _desc,
                maxLines: 3,
                decoration: InputDecoration(labelText: l.evFieldDescription),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('evPickStart'),
                      icon: const Icon(Icons.event),
                      onPressed: () async {
                        final v = await _pick(_start);
                        if (v != null) setState(() => _start = v);
                      },
                      label: Text(
                        _start == null ? l.evStarts : fmt.format(_start!),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('evPickEnd'),
                      icon: const Icon(Icons.event_available),
                      onPressed: () async {
                        final v = await _pick(_end ?? _start);
                        if (v != null) setState(() => _end = v);
                      },
                      label: Text(_end == null ? l.evEnds : fmt.format(_end!)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldVenue'),
                controller: _venue,
                decoration: InputDecoration(labelText: l.evFieldVenue),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldCity'),
                controller: _city,
                decoration: InputDecoration(labelText: l.evFieldCity),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldUrl'),
                controller: _url,
                decoration: InputDecoration(labelText: l.evFieldUrl),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('evFieldCap'),
                controller: _cap,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.evFieldCapacity),
              ),
              const SizedBox(height: 12),
              for (final i in state.issues)
                Text(
                  issue(i),
                  key: Key('evIssue-${i.name}'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (state.error != null)
                Text(
                  opportunityErrorText(l, state.error!),
                  key: const Key('opError'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (state.saved) Text(l.evCreated, key: const Key('evCreated')),
              const SizedBox(height: 12),
              FilledButton(
                key: const Key('evSubmit'),
                onPressed: state.saving
                    ? null
                    : () async {
                        final ok = await ref
                            .read(eventFormControllerProvider.notifier)
                            .submit(_draft);
                        if (ok && context.mounted) context.go('/events');
                      },
                child: Text(l.evCreate),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
