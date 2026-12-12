import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/profile_controller.dart';
import '../models/profile.dart';
import 'section_scaffold.dart';

/// Section 3: career objective (up to 300 characters) and "open to" tags.
class ObjectiveEditScreen extends ConsumerStatefulWidget {
  const ObjectiveEditScreen({super.key});

  @override
  ConsumerState<ObjectiveEditScreen> createState() => _ObjectiveEditScreenState();
}

class _ObjectiveEditScreenState extends ConsumerState<ObjectiveEditScreen> {
  final _text = TextEditingController();
  final _open = <String>{};
  bool _filled = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final c = ref.read(profileControllerProvider.notifier);
      c.clearMessages();
      if (ref.read(profileControllerProvider).bundle == null) c.load();
    });
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _fill() {
    final b = ref.read(profileControllerProvider).bundle;
    if (_filled || b == null) return;
    _filled = true;
    final p = b.profile ?? const Profile(userId: '');
    _text.text = p.objective ?? '';
    _open.addAll(p.openTo);
  }

  String _label(AppLocalizations l, String v) => switch (v) {
    'mentoring' => l.pfOpenMentoring,
    'referrals' => l.pfOpenReferrals,
    'hiring' => l.pfOpenHiring,
    _ => l.pfOpenInternships,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(profileControllerProvider);
    _fill();
    return SectionScaffold(
      title: l.pfSecObjective,
      onBack: () => context.go('/profile'),
      children: [
        if (state.bundle == null && state.loading)
          const Center(child: CircularProgressIndicator())
        else ...[
          SectionMessages(
            saved: state.saved,
            fieldError: state.fieldError,
            failure: state.failure,
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('objective'),
            controller: _text,
            minLines: 3,
            maxLines: 5,
            maxLength: 300,
            decoration: InputDecoration(labelText: l.pfObjective),
          ),
          const SizedBox(height: 8),
          Text(l.pfOpenTo, style: Theme.of(context).textTheme.titleSmall),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: [
              for (final v in openToOptions)
                FilterChip(
                  key: Key('open-$v'),
                  label: Text(_label(l, v)),
                  selected: _open.contains(v),
                  onSelected: (on) =>
                      setState(() => on ? _open.add(v) : _open.remove(v)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            key: const Key('saveObjective'),
            onPressed: state.saving
                ? null
                : () => ref
                      .read(profileControllerProvider.notifier)
                      .saveObjective(
                        objective: _text.text,
                        openTo: _open.toList(),
                      ),
            child: Text(l.saveButton),
          ),
        ],
      ],
    );
  }
}
