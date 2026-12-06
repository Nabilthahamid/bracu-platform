import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/share/share_service.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_detail.dart';
import 'business_report_dialog.dart';

/// A logo from a short-lived signed link, or a letter when there is none. [bytes] is the
/// just-picked picture in the form preview.
class BusinessLogo extends ConsumerWidget {
  const BusinessLogo({
    super.key,
    required this.name,
    this.logoKey,
    this.bytes,
    this.size = 56,
  });
  final String name;
  final String? logoKey;
  final Uint8List? bytes;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final letter = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: scheme.primaryContainer,
      child: Text(
        name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase(),
        style: TextStyle(
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
          color: scheme.onPrimaryContainer,
        ),
      ),
    );
    Widget child = letter;
    if (bytes != null) {
      child = Image.memory(
        bytes!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => letter,
      );
    } else if (logoKey != null) {
      final url = ref.watch(businessLogoUrlProvider(logoKey));
      final value = url.asData?.value;
      if (value != null) {
        child = Image.network(
          value,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => letter,
        );
      }
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(width: size, height: size, child: child),
    );
  }
}

/// The notice before the first link of a session. Open returns true, Cancel false.
class LeavingSheet extends StatelessWidget {
  const LeavingSheet({super.key, required this.host});
  final String host;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        key: const Key('bizLeaveSheet'),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.bizLeaveTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(l.bizLeaveBody),
            const SizedBox(height: 8),
            Text(
              l.bizLeaveHost(host),
              key: const Key('bizLeaveHost'),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  key: const Key('bizLeaveCancel'),
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l.bizCancel),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('bizLeaveOpen'),
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(l.bizOpen),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens a listing's link outside the app. The first time in a session the notice comes first;
/// the controller refuses to open without it.
Future<void> openBusinessLink(
  BuildContext context,
  WidgetRef ref,
  BusinessListing listing,
) async {
  final c = ref.read(openBusinessControllerProvider.notifier);
  if (c.needsNotice) {
    final ok = await showModalBottomSheet<bool>(
      context: context,
      builder: (_) => LeavingSheet(host: listing.host),
    );
    if (ok != true) return;
    await c.openBusiness(listing, confirmed: true);
  } else {
    await c.openBusiness(listing);
  }
}

Future<void> shareBusiness(
  WidgetRef ref,
  AppLocalizations l,
  BusinessListing b,
) => ref
    .read(shareServiceProvider)
    .share(text: l.bizShareText(b.name, businessLink(b.id)), subject: b.name);

/// One business card. Tapping it asks to leave the app; the small button opens the details.
/// With [preview] it is only for looking at (the form).
class BusinessCard extends ConsumerWidget {
  const BusinessCard({
    super.key,
    required this.listing,
    this.preview = false,
    this.previewBytes,
  });
  final BusinessListing listing;
  final bool preview;
  final Uint8List? previewBytes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final b = listing;
    final theme = Theme.of(context);
    return Card(
      key: Key('bizCard-${b.id}'),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: preview ? null : () => openBusinessLink(context, ref, b),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BusinessLogo(
                    name: b.name,
                    logoKey: b.logoKey,
                    bytes: previewBytes,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.name.isEmpty ? '…' : b.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          b.shortDescription,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (!preview)
                    IconButton(
                      key: Key('bizDetailsBtn-${b.id}'),
                      tooltip: l.bizDetails,
                      icon: const Icon(Icons.info_outline),
                      onPressed: () => showBusinessDetail(context, b),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  if ((b.city ?? '').isNotEmpty)
                    Chip(
                      avatar: const Icon(Icons.place_outlined, size: 16),
                      label: Text(b.city!),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (b.ownerRole.isNotEmpty)
                    Chip(
                      key: Key('bizMember-${b.id}'),
                      label: Text(
                        b.ownerIsAlumnus
                            ? l.bizMemberAlumnus
                            : l.bizMemberStudent,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l.bizNotVerified,
                key: Key('bizNotVerified-${b.id}'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cards in one or two columns, depending on the width.
class BusinessCardGrid extends StatelessWidget {
  const BusinessCardGrid({super.key, required this.items});
  final List<BusinessListing> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 700 ? 2 : 1;
        final w = (c.maxWidth - (cols - 1) * 8) / cols;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final b in items)
              SizedBox(
                width: w,
                child: BusinessCard(listing: b),
              ),
          ],
        );
      },
    );
  }
}

/// Used by the detail view: the report dialog needs the id only.
Future<void> reportBusiness(BuildContext context, String id) =>
    showBusinessReportDialog(context, id);
