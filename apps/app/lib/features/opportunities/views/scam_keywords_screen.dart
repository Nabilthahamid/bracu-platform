import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/scam_keyword_controller.dart';
import '../models/scam_pattern.dart';
import 'opportunity_text.dart';
import 'staff_gate.dart';

String _signalName(AppLocalizations l, String s) => switch (s) {
  'upfront_fee' => l.scamUpfrontFee,
  'chat_app_only' => l.scamChatApp,
  'sensitive_data' => l.scamSensitive,
  'pressure' => l.scamPressure,
  _ => l.scamTooGood,
};

/// Staff only: add, switch off or delete the keyword rules the scam check uses.
class ScamKeywordsScreen extends ConsumerStatefulWidget {
  const ScamKeywordsScreen({super.key});

  @override
  ConsumerState<ScamKeywordsScreen> createState() => _ScamKeywordsScreenState();
}

class _ScamKeywordsScreenState extends ConsumerState<ScamKeywordsScreen> {
  final _text = TextEditingController();
  String _signal = scamKeywordSignals.first;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return StaffGate(
      title: l.scamTitle,
      onStaff: (r) => r.read(scamKeywordControllerProvider.notifier).load(),
      child: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(scamKeywordControllerProvider);
          final c = ref.read(scamKeywordControllerProvider.notifier);
          if (state.loading && state.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: PageBody(
              maxWidth: 760,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(l.scamHelp),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DropdownButtonFormField<String>(
                            key: const Key('scamSignal'),
                            initialValue: _signal,
                            decoration: InputDecoration(
                              labelText: l.scamSignal,
                            ),
                            items: [
                              for (final s in scamKeywordSignals)
                                DropdownMenuItem(
                                  value: s,
                                  child: Text(_signalName(l, s)),
                                ),
                            ],
                            onChanged: (v) =>
                                setState(() => _signal = v ?? _signal),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            key: const Key('scamPattern'),
                            controller: _text,
                            decoration: InputDecoration(
                              labelText: l.scamPattern,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: FilledButton(
                              key: const Key('scamAdd'),
                              onPressed: () async {
                                if (await c.add(_signal, _text.text)) {
                                  _text.clear();
                                }
                              },
                              child: Text(l.scamAdd),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (state.error != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        opportunityErrorText(l, state.error!),
                        key: const Key('opError'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  for (final p in state.items)
                    Card(
                      key: Key('scam-${p.id}'),
                      child: ListTile(
                        title: Text(p.pattern),
                        subtitle: Text(_signalName(l, p.signal)),
                        leading: Switch(
                          key: Key('scamSwitch-${p.id}'),
                          value: p.isActive,
                          onChanged: (v) => c.setActive(p.id, v),
                        ),
                        trailing: IconButton(
                          key: Key('scamDelete-${p.id}'),
                          tooltip: l.scamDelete,
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => c.remove(p.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
