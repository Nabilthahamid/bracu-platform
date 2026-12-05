import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/posting_setting_controller.dart';
import 'opportunity_text.dart';
import 'staff_gate.dart';

/// Section j (staff only): who may post an opportunity.
class PostingSettingScreen extends ConsumerWidget {
  const PostingSettingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.opSettingsTitle,
      onStaff: (r) => r.read(postingSettingControllerProvider.notifier).load(),
      child: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(postingSettingControllerProvider);
          final ctrl = ref.read(postingSettingControllerProvider.notifier);
          if (state.loading) return const Center(child: CircularProgressIndicator());
          String label(String m) => switch (m) {
            'alumni_and_staff' => l.opModeAlumni,
            'staff_only' => l.opModeStaff,
            _ => l.opModeVerified,
          };
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(l.opSettingsHelp),
                  for (final m in postingModes)
                    ListTile(
                      key: Key('opMode-$m'),
                      title: Text(label(m)),
                      leading: Icon(state.value == m ? Icons.radio_button_checked : Icons.radio_button_off),
                      onTap: () => ctrl.save(m),
                    ),
                  if (state.saved) Text(l.opSettingsSaved, key: const Key('opSettingsSaved')),
                  if (state.error != null) Text(opportunityErrorText(l, state.error!), key: const Key('opError')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
