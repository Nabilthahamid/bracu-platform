import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_text.dart';

Future<void> showBusinessReportDialog(BuildContext context, String listingId) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ReportDialog(listingId: listingId),
  );
}

class _ReportDialog extends ConsumerStatefulWidget {
  const _ReportDialog({required this.listingId});
  final String listingId;

  @override
  ConsumerState<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends ConsumerState<_ReportDialog> {
  BusinessReportReason _reason = BusinessReportReason.scam;
  final _detail = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(reportBusinessControllerProvider.notifier).reset(),
    );
  }

  @override
  void dispose() {
    _detail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(reportBusinessControllerProvider);
    return AlertDialog(
      key: const Key('bizReportDialog'),
      title: Text(l.bizReportTitle),
      content: SingleChildScrollView(
        child: state.sent
            ? Text(l.bizReportSent, key: const Key('bizReportSent'))
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RadioGroup<BusinessReportReason>(
                    groupValue: _reason,
                    onChanged: (v) => setState(() => _reason = v ?? _reason),
                    child: Column(
                      children: [
                        for (final r in BusinessReportReason.values)
                          RadioListTile<BusinessReportReason>(
                            key: Key('bizReason-${r.db}'),
                            value: r,
                            title: Text(businessReasonText(l, r)),
                            dense: true,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const Key('bizReportDetail'),
                    controller: _detail,
                    maxLength: 300,
                    decoration: InputDecoration(labelText: l.bizReportDetail),
                  ),
                  const SizedBox(height: 12),
                  if (state.error != null)
                    Text(
                      businessErrorText(l, state.error!),
                      key: const Key('bizError'),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                ],
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(state.sent ? l.bizClose : l.bizCancel),
        ),
        if (!state.sent)
          FilledButton(
            key: const Key('bizReportSend'),
            onPressed: state.sending
                ? null
                : () => ref
                      .read(reportBusinessControllerProvider.notifier)
                      .send(
                        BusinessReport(
                          listingId: widget.listingId,
                          reason: _reason,
                          detail: _detail.text,
                        ),
                      ),
            child: Text(l.bizReportSend),
          ),
      ],
    );
  }
}
