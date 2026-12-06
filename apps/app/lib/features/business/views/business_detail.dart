import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import '../models/business_error.dart';
import '../models/business_models.dart';
import 'business_card.dart';
import 'business_report_dialog.dart';
import 'business_text.dart';

/// Everything about one listing. Contact details appear only when the owner chose to show them
/// (the server sends them to nobody else). The link opens outside the app, after the notice.
class BusinessDetailContent extends ConsumerWidget {
  const BusinessDetailContent({super.key, required this.listing});
  final BusinessListing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final b = listing;
    final theme = Theme.of(context);
    return Column(
      key: const Key('bizDetail'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            BusinessLogo(name: b.name, logoKey: b.logoKey, size: 72),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    b.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (b.categoryName.isNotEmpty) Text(b.categoryName),
                  if (b.ownerRole.isNotEmpty)
                    Text(
                      b.ownerIsAlumnus
                          ? l.bizMemberAlumnus
                          : l.bizMemberStudent,
                      style: theme.textTheme.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(b.shortDescription),
        if ((b.details ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(b.details!),
        ],
        if ((b.city ?? '').isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.place_outlined, size: 18),
              const SizedBox(width: 4),
              Text(b.city!),
            ],
          ),
        ],
        if (b.hasContact) ...[
          const SizedBox(height: 12),
          Text(l.bizContact, style: theme.textTheme.titleSmall),
          if ((b.contactEmail ?? '').isNotEmpty)
            SelectableText(b.contactEmail!, key: const Key('bizContactEmail')),
          if ((b.contactPhone ?? '').isNotEmpty)
            SelectableText(b.contactPhone!, key: const Key('bizContactPhone')),
        ],
        const SizedBox(height: 12),
        Text(
          l.bizNotVerified,
          key: const Key('bizDetailNotVerified'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              key: const Key('bizOpenLink'),
              icon: const Icon(Icons.open_in_new),
              label: Text(l.bizOpenLink),
              onPressed: () => openBusinessLink(context, ref, b),
            ),
            OutlinedButton.icon(
              key: const Key('bizShare'),
              icon: const Icon(Icons.share_outlined),
              label: Text(l.bizShare),
              onPressed: () => shareBusiness(ref, l, b),
            ),
            if (!b.isMine)
              OutlinedButton.icon(
                key: const Key('bizReport'),
                icon: const Icon(Icons.flag_outlined),
                label: Text(l.bizReport),
                onPressed: () => showBusinessReportDialog(context, b.id),
              ),
          ],
        ),
      ],
    );
  }
}

Future<void> showBusinessDetail(BuildContext context, BusinessListing b) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: BusinessDetailContent(listing: b),
      ),
    ),
  );
}

/// `/business/:id`, the page a shared link opens.
class BusinessDetailScreen extends ConsumerStatefulWidget {
  const BusinessDetailScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<BusinessDetailScreen> createState() =>
      _BusinessDetailScreenState();
}

class _BusinessDetailScreenState extends ConsumerState<BusinessDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          ref.read(businessDetailControllerProvider(widget.id).notifier).load(),
    );
  }

  // The same screen is reused when the link changes to another listing.
  @override
  void didUpdateWidget(BusinessDetailScreen old) {
    super.didUpdateWidget(old);
    if (old.id != widget.id) {
      Future.microtask(
        () => ref
            .read(businessDetailControllerProvider(widget.id).notifier)
            .load(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(businessDetailControllerProvider(widget.id));
    return Scaffold(
      appBar: AppBar(
        title: Text(l.bizTitle),
        leading: BackButton(onPressed: () => context.go('/business')),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : state.listing == null
          ? Center(
              child: Text(
                businessErrorText(l, state.error ?? const BusinessNotFound()),
                key: const Key('bizError'),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: PageBody(
                maxWidth: 640,
                child: BusinessDetailContent(listing: state.listing!),
              ),
            ),
    );
  }
}
