import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/training_controller.dart';
import '../models/training.dart';
import 'form_actions.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';

/// Section 5: training and certificates, each with an optional certificate file.
class TrainingEditScreen extends StatelessWidget {
  const TrainingEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<Training>(
      title: l.pfSecTraining,
      provider: trainingControllerProvider,
      itemTitle: (t) => t.title ?? '',
      itemSubtitle: (t) => [t.provider, t.year?.toString()]
          .where((s) => s != null && s.isNotEmpty)
          .join(' · '),
      openForm: (context, existing) =>
          showFormDialog(context, _TrainingForm(existing: existing)),
    );
  }
}

class _TrainingForm extends ConsumerStatefulWidget {
  const _TrainingForm({this.existing});
  final Training? existing;

  @override
  ConsumerState<_TrainingForm> createState() => _TrainingFormState();
}

class _TrainingFormState extends ConsumerState<_TrainingForm> {
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _provider = TextEditingController(text: widget.existing?.provider);
  late final _year = TextEditingController(
    text: widget.existing?.year?.toString() ?? '',
  );
  late String? _fileId = widget.existing?.fileId;

  @override
  void dispose() {
    for (final c in [_title, _provider, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _attach() async {
    final file = await ref
        .read(filePickerServiceProvider)
        .pickDocument(extensions: const ['pdf', 'png', 'jpg', 'jpeg']);
    if (file == null) return;
    final id = await ref
        .read(trainingControllerProvider.notifier)
        .uploadCertificate(file);
    if (id != null && mounted) setState(() => _fileId = id);
  }

  Future<void> _save() async {
    final ok = await ref
        .read(trainingControllerProvider.notifier)
        .save(
          Training(
            id: widget.existing?.id,
            title: _title.text,
            provider: _provider.text,
            year: parseInt(_year.text),
            fileId: _fileId,
          ),
        );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(trainingControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('trTitle'),
            controller: _title,
            decoration: InputDecoration(labelText: l.pfTrTitle),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('trProvider'),
            controller: _provider,
            decoration: InputDecoration(labelText: l.pfTrProvider),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('trYear'),
            controller: _year,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l.pfYear),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('trAttach'),
            onPressed: _attach,
            icon: const Icon(Icons.attach_file),
            label: Text(_fileId == null ? l.pfTrAttach : l.pfTrAttached),
          ),
          const SizedBox(height: 8),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
