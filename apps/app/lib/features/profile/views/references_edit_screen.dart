import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/references_controller.dart';
import '../models/reference.dart';
import 'form_actions.dart';
import 'section_list_scaffold.dart';
import 'section_scaffold.dart';

/// Section 10: references (optional). Only you and OCSAR staff can see them.
class ReferencesEditScreen extends StatelessWidget {
  const ReferencesEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SectionListScaffold<Reference>(
      title: l.pfSecReferences,
      provider: referencesControllerProvider,
      itemTitle: (r) => r.name ?? '',
      itemSubtitle: (r) => [r.position, r.organization]
          .where((s) => s != null && s.isNotEmpty)
          .join(' · '),
      openForm: (context, existing) =>
          showFormDialog(context, _ReferenceForm(existing: existing)),
    );
  }
}

class _ReferenceForm extends ConsumerStatefulWidget {
  const _ReferenceForm({this.existing});
  final Reference? existing;

  @override
  ConsumerState<_ReferenceForm> createState() => _ReferenceFormState();
}

class _ReferenceFormState extends ConsumerState<_ReferenceForm> {
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _position = TextEditingController(text: widget.existing?.position);
  late final _org = TextEditingController(text: widget.existing?.organization);
  late final _relation = TextEditingController(text: widget.existing?.relation);
  late final _contact = TextEditingController(text: widget.existing?.contact);

  @override
  void dispose() {
    for (final c in [_name, _position, _org, _relation, _contact]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final ok = await ref
        .read(referencesControllerProvider.notifier)
        .save(
          Reference(
            id: widget.existing?.id,
            name: _name.text,
            position: _position.text,
            organization: _org.text,
            relation: _relation.text,
            contact: _contact.text,
          ),
        );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(referencesControllerProvider);
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.pfRefPrivateNote, style: Theme.of(context).textTheme.bodySmall),
          SectionMessages(fieldError: state.fieldError, failure: state.failure),
          const SizedBox(height: 12),
          TextField(
            key: const Key('refName'),
            controller: _name,
            decoration: InputDecoration(labelText: l.pfRefName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('refPosition'),
            controller: _position,
            decoration: InputDecoration(labelText: l.pfJobPosition),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('refOrg'),
            controller: _org,
            decoration: InputDecoration(labelText: l.pfRefOrganization),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('refRelation'),
            controller: _relation,
            decoration: InputDecoration(labelText: l.pfRefRelation),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('refContact'),
            controller: _contact,
            decoration: InputDecoration(labelText: l.pfRefContact),
          ),
          const SizedBox(height: 12),
          FormActions(onSave: _save, saving: state.saving),
        ],
      ),
    );
  }
}
