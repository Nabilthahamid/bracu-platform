import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/staff_gate.dart';
import '../controllers/classroom_controllers.dart';
import 'class_text.dart';

/// Staff only. The server checks the role on every call.
class TeacherApprovalQueueScreen extends ConsumerWidget {
  const TeacherApprovalQueueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(teacherApprovalControllerProvider);
    final ctl = ref.read(teacherApprovalControllerProvider.notifier);
    return StaffGate(
      title: l.clsStaffTitle,
      onStaff: (r) => r.read(teacherApprovalControllerProvider.notifier).load(),
      child: s.loading
          ? const SkeletonList(count: 3)
          : s.items.isEmpty
              ? Column(children: [ClassErrorLine(s.error), Expanded(child: EmptyState(icon: Icons.verified_user_outlined, title: l.clsNoRequests))])
              : ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    ClassErrorLine(s.error),
                    for (final r in s.items)
                      Card(
                        key: Key('req-${r.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.fullName, style: Theme.of(context).textTheme.titleMedium),
                              Text(r.email),
                              if (r.departmentName != null) Text(r.departmentName!),
                              if (r.note != null) Text(r.note!),
                              Row(
                                children: [
                                  FilledButton(
                                    key: Key('approve-${r.id}'),
                                    onPressed: s.busy ? null : () => ctl.review(r.id, approve: true),
                                    child: Text(l.clsApprove),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    key: Key('reject-${r.id}'),
                                    onPressed: s.busy ? null : () => _reject(context, ctl, r.id),
                                    child: Text(l.clsReject),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
    );
  }

  Future<void> _reject(BuildContext context, TeacherApprovalController ctl, String id) async {
    final l = AppLocalizations.of(context);
    final text = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.clsReject),
        content: TextField(
          key: const Key('rejectReason'),
          controller: text,
          maxLength: 300,
          decoration: InputDecoration(labelText: l.clsRejectReason),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l.clsCancel)),
          FilledButton(onPressed: () => Navigator.pop(c, text.text), child: Text(l.clsReject)),
        ],
      ),
    );
    text.dispose();
    if (reason != null) await ctl.review(id, approve: false, reason: reason);
  }
}
