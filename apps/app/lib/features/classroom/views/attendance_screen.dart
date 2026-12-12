import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/report_controllers.dart';
import 'asg_text.dart';

String attendanceStatusLabel(AppLocalizations l, String s) => switch (s) {
  'present' => l.attPresent,
  'late' => l.attLate,
  'excused' => l.attExcused,
  'pending' => l.attPending,
  _ => l.attAbsent,
};

/// Attendance for one class. A teacher or ta opens a session and reads out the code; a student types it.
class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key, required this.classId, required this.canWrite});
  final String classId;
  final bool canWrite;

  @override
  ConsumerState<AttendanceScreen> createState() => _State();
}

class _State extends ConsumerState<AttendanceScreen> {
  final _title = TextEditingController();
  final _minutes = TextEditingController(text: '10');
  final _code = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (widget.canWrite) {
        ref.read(attendanceControllerProvider(widget.classId).notifier).load();
      } else {
        ref.read(myAttendanceControllerProvider(widget.classId).notifier).load();
      }
    });
  }

  @override
  void dispose() {
    _title.dispose();
    _minutes.dispose();
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/classes/${widget.classId}')), title: Text(l.attTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: widget.canWrite ? _teacher(l) : _student(l)),
    );
  }

  List<Widget> _teacher(AppLocalizations l) {
    final s = ref.watch(attendanceControllerProvider(widget.classId));
    final ctl = ref.read(attendanceControllerProvider(widget.classId).notifier);
    final open = s.open;
    return [
      if (open == null) ...[
        TextField(key: const Key('attTitle'), controller: _title, maxLength: 120, decoration: InputDecoration(labelText: l.attSessionTitle)),
        const SizedBox(height: 12),
        TextField(
          key: const Key('attMinutes'),
          controller: _minutes,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: l.attMinutes),
        ),
        const SizedBox(height: 12),
        AsgErrorLine(s.error),
        BusyButton(
          key: const Key('attOpen'),
          label: l.attOpen,
          busy: s.busy,
          onPressed: () => ctl.open(_title.text, int.tryParse(_minutes.text.trim()) ?? 0),
        ),
      ] else
        Card(
          key: const Key('attOpenCard'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(open.title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(l.attCodeIs, style: Theme.of(context).textTheme.labelMedium),
              SelectableText(open.code ?? '', key: const Key('attCode'), style: Theme.of(context).textTheme.displaySmall),
              Text(l.attCounts('${open.present + open.late + open.excused}', '${open.total}')),
              AsgErrorLine(s.error),
              Wrap(children: [
                TextButton(key: const Key('attRefresh'), onPressed: ctl.load, child: Text(l.aiRefresh)),
                TextButton(key: const Key('attClose'), onPressed: () => ctl.close(open.id), child: Text(l.attClose)),
              ]),
            ]),
          ),
        ),
      const SizedBox(height: 16),
      for (final x in s.sessions.where((x) => !x.isOpen))
        ExpansionTile(
          key: Key('att-${x.id}'),
          title: Text(x.title),
          subtitle: Text(l.attSummaryLine('${x.present}', '${x.late}', '${x.excused}', '${x.absent}')),
          onExpansionChanged: (v) {
            if (v) ctl.loadRoster(x.id);
          },
          children: [
            if (s.rosterFor == x.id)
              for (final r in s.roster)
                ListTile(
                  title: Text(r.name),
                  trailing: PopupMenuButton<String>(
                    key: Key('set-${r.studentId}'),
                    initialValue: r.status,
                    onSelected: (v) => ctl.setStatus(x.id, r.studentId, v),
                    itemBuilder: (_) => [
                      for (final v in const ['present', 'late', 'excused', 'absent'])
                        PopupMenuItem(value: v, child: Text(attendanceStatusLabel(l, v))),
                    ],
                    child: Chip(label: Text(attendanceStatusLabel(l, r.status))),
                  ),
                ),
          ],
        ),
    ];
  }

  List<Widget> _student(AppLocalizations l) {
    final s = ref.watch(myAttendanceControllerProvider(widget.classId));
    final ctl = ref.read(myAttendanceControllerProvider(widget.classId).notifier);
    final open = s.open;
    return [
      if (open != null && open.status == 'pending') ...[
        Text(open.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        TextField(
          key: const Key('attCodeInput'),
          controller: _code,
          textCapitalization: TextCapitalization.characters,
          maxLength: 5,
          decoration: InputDecoration(labelText: l.attEnterCode),
        ),
        const SizedBox(height: 12),
        AsgErrorLine(s.error),
        BusyButton(key: const Key('attMark'), label: l.attMarkMe, busy: s.busy, onPressed: () => ctl.mark(open.sessionId, _code.text)),
      ] else if (open != null)
        Text(l.attMarkedDone, key: const Key('attDone')),
      const SizedBox(height: 16),
      if (s.rows.isEmpty) Text(l.attNone),
      for (final r in s.rows.where((r) => !r.isOpen))
        ListTile(key: Key('my-${r.sessionId}'), title: Text(r.title), trailing: Chip(label: Text(attendanceStatusLabel(l, r.status)))),
    ];
  }
}
