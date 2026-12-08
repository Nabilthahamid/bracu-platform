import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../models/classroom_models.dart';
import 'class_text.dart';

/// Names and roles of active members. The teacher can remove a student; nobody sees an email
/// or a student id here.
class PeopleScreen extends StatelessWidget {
  const PeopleScreen({
    super.key,
    required this.people,
    required this.canRemove,
    required this.onRemove,
  });
  final List<ClassMember> people;
  final bool canRemove;
  final Future<void> Function(ClassMember) onRemove;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListView(
      children: [
        for (final m in people)
          ListTile(
            key: Key('person-${m.userId}'),
            leading: const Icon(Icons.person_outline),
            title: Text(m.fullName),
            subtitle: Text(roleLabel(l, m.role)),
            trailing: canRemove && m.role != 'teacher'
                ? IconButton(
                    key: Key('remove-${m.userId}'),
                    tooltip: l.clsRemove,
                    icon: const Icon(Icons.person_remove_outlined),
                    onPressed: () async {
                      final ok = await confirmDialog(
                        context,
                        title: l.clsRemoveBody(m.fullName),
                      );
                      if (ok) await onRemove(m);
                    },
                  )
                : null,
          ),
      ],
    );
  }
}
