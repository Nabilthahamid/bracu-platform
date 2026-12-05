import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/errors.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/verification_controller.dart';
import '../models/verification_models.dart';

/// "Verification": your status, and a box to claim an alumni record with a code.
/// A View talks only to its controller; it never touches Supabase.
class VerifyView extends ConsumerStatefulWidget {
  const VerifyView({super.key});

  @override
  ConsumerState<VerifyView> createState() => _VerifyViewState();
}

class _VerifyViewState extends ConsumerState<VerifyView> {
  final _token = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(verificationControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _token.dispose();
    super.dispose();
  }

  String _method(AppLocalizations l, String m) => switch (m) {
    'alumni_record' => l.methodAlumniRecord,
    'manual_review' => l.methodManualReview,
    _ => l.methodBracuEmail,
  };

  String _status(AppLocalizations l, String s) => switch (s) {
    'approved' => l.verifyApproved,
    'rejected' => l.verifyRejected,
    _ => l.verifyPending,
  };

  String _claimError(AppLocalizations l, ClaimFailure f) => switch (f) {
    ClaimFailure.invalidToken => l.errClaimInvalid,
    ClaimFailure.differentEmail => l.errClaimDifferentEmail,
    ClaimFailure.notActive => l.errClaimNotActive,
    ClaimFailure.empty => l.errClaimEmpty,
    ClaimFailure.network => dataFailureText(l, DataFailure.network),
    ClaimFailure.unknown => dataFailureText(l, DataFailure.unknown),
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(verificationControllerProvider);
    final error = Theme.of(context).colorScheme.error;

    return Scaffold(
      appBar: AppBar(title: Text(l.verifyTitle)),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      l.verifyStatusTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (state.failure != null)
                      Text(
                        dataFailureText(l, state.failure!),
                        key: const Key('verifyFailure'),
                        style: TextStyle(color: error),
                      )
                    else if (state.records.isEmpty)
                      Text(l.verifyNone, key: const Key('verifyNone'))
                    else
                      for (final r in state.records)
                        ListTile(
                          key: Key('verification-${r.id}'),
                          title: Text(_method(l, r.method)),
                          trailing: Text(_status(l, r.status)),
                        ),
                    const Divider(height: 32),
                    Text(
                      l.claimTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(l.claimHelp),
                    const SizedBox(height: 8),
                    TextField(
                      key: const Key('claimTokenField'),
                      controller: _token,
                      decoration: InputDecoration(labelText: l.claimTokenLabel),
                    ),
                    const SizedBox(height: 8),
                    FilledButton(
                      key: const Key('claimButton'),
                      onPressed: state.claiming
                          ? null
                          : () => ref
                                .read(verificationControllerProvider.notifier)
                                .claim(_token.text),
                      child: Text(l.claimButton),
                    ),
                    if (state.claimFailure != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          _claimError(l, state.claimFailure!),
                          key: const Key('claimError'),
                          style: TextStyle(color: error),
                        ),
                      ),
                    if (state.claimed)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(l.claimDone, key: const Key('claimDone')),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
