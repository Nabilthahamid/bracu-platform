import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import '../models/classroom_models.dart';
import 'class_text.dart';

class CreateClassScreen extends ConsumerStatefulWidget {
  const CreateClassScreen({super.key});

  @override
  ConsumerState<CreateClassScreen> createState() => _CreateClassScreenState();
}

class _CreateClassScreenState extends ConsumerState<CreateClassScreen> {
  final _code = TextEditingController();
  final _title = TextEditingController();
  final _section = TextEditingController();
  final _term = TextEditingController();

  @override
  void dispose() {
    for (final c in [_code, _title, _section, _term]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final id = await ref.read(myClassesControllerProvider.notifier).create(
      NewClassDraft(
        courseCode: _code.text,
        courseTitle: _title.text,
        section: _section.text,
        term: _term.text,
      ),
    );
    if (id != null && mounted) context.go('/classes/$id');
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(myClassesControllerProvider);
    Widget field(String key, TextEditingController c, String label, {int max = 200}) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextField(
            key: Key(key),
            controller: c,
            maxLength: max,
            decoration: InputDecoration(labelText: label),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: Text(l.clsCreate)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          field('courseCode', _code, l.clsCourseCode, max: 20),
          field('courseTitle', _title, l.clsCourseTitle),
          field('section', _section, l.clsSection, max: 10),
          field('term', _term, l.clsTerm, max: 20),
          ClassErrorLine(s.error),
          BusyButton(
            key: const Key('createSubmit'),
            label: l.clsCreate,
            busy: s.busy,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
