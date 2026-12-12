import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import 'class_text.dart';

class RequestTeacherScreen extends ConsumerStatefulWidget {
  const RequestTeacherScreen({super.key});

  @override
  ConsumerState<RequestTeacherScreen> createState() => _State();
}

class _State extends ConsumerState<RequestTeacherScreen> {
  final _note = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(teacherRequestControllerProvider.notifier).load());
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(teacherRequestControllerProvider);
    final r = s.request;
    final pending = r?.status == 'pending';
    return Scaffold(
      appBar: AppBar(title: Text(l.clsRequestTeacher)),
      body: s.loading
          ? const SkeletonList(count: 2)
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (r != null && r.status == 'approved')
                  Text(l.clsRequestApproved, key: const Key('requestApproved')),
                if (pending) Text(l.clsRequestPending, key: const Key('requestPending')),
                if (r != null && r.status == 'rejected')
                  Text(l.clsRequestRejected(r.rejectReason ?? ''), key: const Key('requestRejected')),
                if (!pending && r?.status != 'approved') ...[
                  const SizedBox(height: 12),
                  Text(l.clsRequestBody),
                  const SizedBox(height: 12),
                  TextField(
                    key: const Key('requestNote'),
                    controller: _note,
                    maxLength: 500,
                    minLines: 3,
                    maxLines: 6,
                    decoration: InputDecoration(labelText: l.clsRequestNote),
                  ),
                  const SizedBox(height: 12),
                  ClassErrorLine(s.error),
                  BusyButton(
                    key: const Key('requestSend'),
                    label: l.clsRequestSend,
                    busy: s.busy,
                    onPressed: () => ref.read(teacherRequestControllerProvider.notifier).submit(_note.text),
                  ),
                ] else
                  ClassErrorLine(s.error),
              ],
            ),
    );
  }
}
