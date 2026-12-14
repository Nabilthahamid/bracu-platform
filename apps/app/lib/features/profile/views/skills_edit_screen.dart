import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/skills_controller.dart';
import '../models/skill.dart';
import 'profile_error_text.dart';
import 'section_scaffold.dart';

/// Section 7: skills. Search the catalogue, pick a level, add. At most 30 skills.
class SkillsEditScreen extends ConsumerStatefulWidget {
  const SkillsEditScreen({super.key});

  @override
  ConsumerState<SkillsEditScreen> createState() => _SkillsEditScreenState();
}

class _SkillsEditScreenState extends ConsumerState<SkillsEditScreen> {
  final _query = TextEditingController();
  SkillLevel _level = SkillLevel.intermediate;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(skillsControllerProvider.notifier).load());
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(skillsControllerProvider);
    final c = ref.read(skillsControllerProvider.notifier);
    final matches = _query.text.trim().isEmpty ? <Skill>[] : c.search(_query.text);
    return SectionScaffold(
      title: l.pfSecSkills,
      children: [
        SectionMessages(fieldError: state.fieldError, failure: state.failure),
        Text(
          l.pfSkillCount(state.items.length, maxSkills),
          key: const Key('skillCount'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('skillSearch'),
                controller: _query,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: l.pfSkillSearch,
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(width: 8),
            DropdownButton<SkillLevel>(
              key: const Key('skillLevel'),
              value: _level,
              items: [
                for (final v in SkillLevel.values)
                  DropdownMenuItem(value: v, child: Text(skillLevelText(l, v))),
              ],
              onChanged: (v) => setState(() => _level = v ?? _level),
            ),
          ],
        ),
        for (final s in matches)
          ListTile(
            key: Key('pick-${s.id}'),
            title: Text(s.name),
            trailing: const Icon(Icons.add),
            onTap: () async {
              if (await c.add(s.id, _level)) setState(_query.clear);
            },
          ),
        const Divider(height: 24),
        if (state.loading && state.items.isEmpty)
          const Center(child: CircularProgressIndicator())
        else if (state.items.isEmpty)
          Text(l.pfListEmpty, key: const Key('listEmpty'))
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final u in state.items)
                InputChip(
                  key: Key('skill-${u.skill.id}'),
                  label: Text(
                    '${u.skill.name} · ${skillLevelText(l, SkillLevel.fromInt(u.level))}',
                  ),
                  onDeleted: () => c.remove(u.skill.id),
                ),
            ],
          ),
      ],
    );
  }
}
