import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/privacy_controller.dart';
import '../models/privacy_models.dart';

/// "Privacy and consents": four separate switches and the data-rights requests.
/// A View talks only to its controller; it never touches Supabase.
class PrivacyView extends ConsumerStatefulWidget {
  const PrivacyView({super.key});

  @override
  ConsumerState<PrivacyView> createState() => _PrivacyViewState();
}

class _PrivacyViewState extends ConsumerState<PrivacyView> {
  final _detail = TextEditingController();
  RequestKind _kind = RequestKind.access;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(privacyControllerProvider.notifier).load());
  }

  @override
  void dispose() {
    _detail.dispose();
    super.dispose();
  }

  String _title(AppLocalizations l, ConsentPurpose p) => switch (p) {
    ConsentPurpose.aiProcessing => l.consentAiTitle,
    ConsentPurpose.aiGrading => l.consentAiGradingTitle,
    ConsentPurpose.admissionsSharing => l.consentAdmissionsTitle,
    ConsentPurpose.profileVisibility => l.consentProfileTitle,
    ConsentPurpose.analytics => l.consentAnalyticsTitle,
  };

  String _desc(AppLocalizations l, ConsentPurpose p) => switch (p) {
    ConsentPurpose.aiProcessing => l.consentAiDesc,
    ConsentPurpose.aiGrading => l.consentAiGradingDesc,
    ConsentPurpose.admissionsSharing => l.consentAdmissionsDesc,
    ConsentPurpose.profileVisibility => l.consentProfileDesc,
    ConsentPurpose.analytics => l.consentAnalyticsDesc,
  };

  String _kindText(AppLocalizations l, RequestKind k) => switch (k) {
    RequestKind.access => l.requestAccess,
    RequestKind.correct => l.requestCorrect,
    RequestKind.erase => l.requestErase,
    RequestKind.withdrawConsent => l.requestWithdraw,
  };

  String _statusText(AppLocalizations l, String s) => switch (s) {
    'in_progress' => l.requestStatusInProgress,
    'done' => l.requestStatusDone,
    'rejected' => l.requestStatusRejected,
    _ => l.requestStatusOpen,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(privacyControllerProvider);
    final controller = ref.read(privacyControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l.privacyTitle)),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(l.privacyIntro),
                    if (state.failure != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        dataFailureText(l, state.failure!),
                        key: const Key('privacyFailure'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    for (final p in ConsentPurpose.values)
                      SwitchListTile(
                        key: Key('consent-${p.db}'),
                        title: Text(_title(l, p)),
                        subtitle: Text(_desc(l, p)),
                        value: state.consents[p] ?? false,
                        onChanged: (v) => controller.setConsent(p, v),
                      ),
                    const Divider(height: 32),
                    Text(
                      l.requestsTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<RequestKind>(
                      key: const Key('requestKind'),
                      initialValue: _kind,
                      items: [
                        for (final k in RequestKind.values)
                          DropdownMenuItem(
                            value: k,
                            child: Text(_kindText(l, k)),
                          ),
                      ],
                      onChanged: (k) => setState(() => _kind = k ?? _kind),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      key: const Key('requestDetail'),
                      controller: _detail,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l.requestDetailLabel,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      key: const Key('requestSendButton'),
                      onPressed: () async {
                        await controller.sendRequest(_kind, _detail.text);
                        if (ref.read(privacyControllerProvider).requestSent) {
                          _detail.clear();
                        }
                      },
                      child: Text(l.requestSend),
                    ),
                    if (state.requestSent)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          l.requestSent,
                          key: const Key('requestSentMessage'),
                        ),
                      ),
                    if (state.requests.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      Text(
                        l.requestHistory,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      for (final r in state.requests)
                        ListTile(
                          key: Key('request-${r.id}'),
                          title: Text(_kindText(l, r.kind)),
                          trailing: Text(_statusText(l, r.status)),
                        ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
