import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/projects_controller.dart';
import '../models/project.dart';
import 'form_actions.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';

/// Section 9: projects and achievements.
class ProjectsEditScreen extends StatelessWidget {
  const ProjectsEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<Project>(
      title: l.pfSecProjects,
      provider: projectsControllerProvider,
      itemTitle: (p) => p.title ?? '',
      itemSubtitle: (p) => [p.year?.toString(), p.description]
          .where((s) => s != null && s.isNotEmpty)
          .join(' · '),
      openForm: (context, existing) =>
          showFormDialog(context, _ProjectForm(existing: existing)),
    );
  }
}

class _ProjectForm extends ConsumerStatefulWidget {
  const _ProjectForm({this.existing});
  final Project? existing;

  @override
  ConsumerState<_ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends ConsumerState<_ProjectForm> {
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _link = TextEditingController(text: widget.existing?.link);
  late final _desc = TextEditingController(text: widget.existing?.description);
  late final _year = TextEditingController(
    text: widget.existing?.year?.toString() ?? '',
  );

  @override
  void dispose() {
    for (final c in [_title, _link, _desc, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final ok = await ref
        .read(projectsControllerProvider.notifier)
        .save(
          Project(
            id: widget.existing?.id,
            title: _title.text,
            link: _link.text,
            description: _desc.text,
            year: parseInt(_year.text),
          ),
        );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(projectsControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('prTitle'),
            controller: _title,
            decoration: InputDecoration(labelText: l.pfPrTitle),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('prLink'),
            controller: _link,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(labelText: l.pfLink),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('prDesc'),
            controller: _desc,
            minLines: 2,
            maxLines: 5,
            maxLength: 1000,
            decoration: InputDecoration(labelText: l.pfDescription),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('prYear'),
            controller: _year,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l.pfYear),
          ),
          const SizedBox(height: 12),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
