import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';
import '../models/profile_models.dart';

class SkillsSection extends ConsumerStatefulWidget {
  const SkillsSection({super.key});

  @override
  ConsumerState<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends ConsumerState<SkillsSection> {
  Skill? _picked;
  int _level = 3;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    final mine = state.skills.map((s) => s.skill.id).toSet();
    final choices = state.catalog.where((s) => !mine.contains(s.id)).toList();
    final picked = choices.contains(_picked) ? _picked : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.skillsTitle, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (state.skills.isEmpty) Text(l.noneYet),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in state.skills)
              InputChip(
                label: Text('${s.skill.name}  ${s.level ?? ''}'),
                onDeleted: () => ref
                    .read(profileControllerProvider.notifier)
                    .removeSkill(s.skill.id),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (choices.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: DropdownButtonFormField<Skill>(
                  key: const Key('skillPicker'),
                  initialValue: picked,
                  decoration: InputDecoration(labelText: l.skillLabel),
                  items: [
                    for (final s in choices)
                      DropdownMenuItem(value: s, child: Text(s.name)),
                  ],
                  onChanged: (v) => setState(() => _picked = v),
                ),
              ),
              const SizedBox(width: 12),
              DropdownButton<int>(
                key: const Key('levelPicker'),
                value: _level,
                items: [
                  for (var i = 1; i <= 5; i++)
                    DropdownMenuItem(value: i, child: Text('$i')),
                ],
                onChanged: (v) => setState(() => _level = v ?? _level),
              ),
              const SizedBox(width: 12),
              FilledButton(
                key: const Key('addSkillButton'),
                onPressed: picked == null
                    ? null
                    : () async {
                        await ref
                            .read(profileControllerProvider.notifier)
                            .addSkill(picked.id, _level);
                        if (mounted) setState(() => _picked = null);
                      },
                child: Text(l.addButton),
              ),
            ],
          ),
      ],
    );
  }
}
