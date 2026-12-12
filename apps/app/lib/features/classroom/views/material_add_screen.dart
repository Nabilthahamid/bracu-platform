import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/files/file_picker_service.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../models/classroom_models.dart';
import 'class_text.dart';

class MaterialAddScreen extends ConsumerStatefulWidget {
  const MaterialAddScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<MaterialAddScreen> createState() => _State();
}

class _State extends ConsumerState<MaterialAddScreen> {
  final _title = TextEditingController();
  final _url = TextEditingController();
  final _body = TextEditingController();
  final _topic = TextEditingController();
  MaterialKind _kind = MaterialKind.link;
  bool _publish = true;
  PickedFile? _file;

  @override
  void dispose() {
    for (final c in [_title, _url, _body, _topic]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick() async {
    final f = await ref.read(filePickerServiceProvider).pickDocument(
      extensions: const ['pdf', 'docx', 'png', 'jpg', 'jpeg'],
    );
    if (f != null) setState(() => _file = f);
  }

  Future<void> _save() async {
    final ok = await ref.read(materialControllerProvider.notifier).add(
      widget.classId,
      MaterialDraft(
        title: _title.text,
        kind: _kind,
        url: _url.text,
        body: _body.text,
        topic: _topic.text.trim().isEmpty ? null : _topic.text.trim(),
        publish: _publish,
      ),
      file: _file,
    );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(materialControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.clsAddMaterial)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('matTitle'),
            controller: _title,
            maxLength: 200,
            decoration: InputDecoration(labelText: l.clsMatTitle),
          ),
          const SizedBox(height: 12),
          SegmentedButton<MaterialKind>(
            segments: [
              ButtonSegment(value: MaterialKind.link, label: Text(l.clsMatKindLink)),
              ButtonSegment(value: MaterialKind.text, label: Text(l.clsMatKindText)),
              ButtonSegment(value: MaterialKind.file, label: Text(l.clsMatKindFile)),
            ],
            selected: {_kind},
            onSelectionChanged: (v) => setState(() => _kind = v.first),
          ),
          const SizedBox(height: 12),
          if (_kind == MaterialKind.link)
            TextField(
              key: const Key('matUrl'),
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(labelText: l.clsMatLink),
            ),
          const SizedBox(height: 12),
          if (_kind == MaterialKind.text)
            TextField(
              key: const Key('matBody'),
              controller: _body,
              maxLength: 10000,
              minLines: 4,
              maxLines: 12,
              decoration: InputDecoration(labelText: l.clsMatText),
            ),
          const SizedBox(height: 12),
          if (_kind == MaterialKind.file)
            OutlinedButton.icon(
              key: const Key('matPick'),
              onPressed: _pick,
              icon: const Icon(Icons.attach_file),
              label: Text(_file?.name ?? l.clsPickFile),
            ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('matTopic'),
            controller: _topic,
            maxLength: 80,
            decoration: InputDecoration(labelText: l.clsMatTopic),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: _publish,
            onChanged: (v) => setState(() => _publish = v),
            title: Text(l.clsMatPublish),
          ),
          const SizedBox(height: 12),
          ClassErrorLine(s.error),
          const SizedBox(height: 12),
          BusyButton(key: const Key('matSave'), label: l.clsAddMaterial, busy: s.busy, onPressed: _save),
        ],
      ),
    );
  }
}
