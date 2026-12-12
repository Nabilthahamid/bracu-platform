import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/business_controllers.dart';
import '../models/business_models.dart';
import 'business_card.dart';
import 'business_text.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// The form to list a business (or edit one). Shows a live preview of the card and says that
/// staff review it first. No price, no payment: only a link that sends visitors out.
class PostBusinessScreen extends ConsumerStatefulWidget {
  const PostBusinessScreen({super.key, this.editing});
  final BusinessListing? editing;

  @override
  ConsumerState<PostBusinessScreen> createState() => _PostBusinessScreenState();
}

class _PostBusinessScreenState extends ConsumerState<PostBusinessScreen> {
  late final TextEditingController _name;
  late final TextEditingController _short;
  late final TextEditingController _details;
  late final TextEditingController _link;
  late final TextEditingController _city;
  late final TextEditingController _email;
  late final TextEditingController _phone;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    _name = TextEditingController(text: e?.name ?? '');
    _short = TextEditingController(text: e?.shortDescription ?? '');
    _details = TextEditingController(text: e?.details ?? '');
    _link = TextEditingController(text: e?.linkUrl ?? '');
    _city = TextEditingController(text: e?.city ?? '');
    _email = TextEditingController(text: e?.contactEmail ?? '');
    _phone = TextEditingController(text: e?.contactPhone ?? '');
    Future.microtask(
      () => ref.read(postBusinessControllerProvider.notifier).load(editing: e),
    );
  }

  @override
  void dispose() {
    for (final c in [_name, _short, _details, _link, _city, _email, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(postBusinessControllerProvider);
    final c = ref.read(postBusinessControllerProvider.notifier);
    final d = state.draft;
    final preview = BusinessListing(
      id: 'preview',
      categoryId: d.categoryId ?? '',
      categoryName:
          state.categories
              .where((x) => x.id == d.categoryId)
              .map((x) => x.name)
              .firstOrNull ??
          '',
      name: d.name.trim(),
      shortDescription: d.shortDescription.trim(),
      linkUrl: d.linkUrl.trim(),
      logoKey: d.logoKey,
      city: d.city.trim(),
      ownerRole: 'student',
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editing == null ? l.bizPostTitle : l.bizEditTitle),
        leading: BackButton(
          onPressed: () => context.go(
            widget.editing == null ? '/business' : '/business/mine',
          ),
        ),
      ),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: PageBody(
                maxWidth: 640,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldName'),
                      controller: _name,
                      maxLength: 120,
                      onChanged: (v) => c.edit((x) => x.copyWith(name: v)),
                      decoration: InputDecoration(labelText: l.bizFName),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: const Key('bizFieldCategory'),
                      initialValue: d.categoryId,
                      decoration: InputDecoration(labelText: l.bizFCategory),
                      items: [
                        for (final cat in state.categories)
                          DropdownMenuItem(
                            value: cat.id,
                            child: Text(cat.name),
                          ),
                      ],
                      onChanged: (v) =>
                          c.edit((x) => x.copyWith(categoryId: v)),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldShort'),
                      controller: _short,
                      maxLength: 280,
                      maxLines: 3,
                      onChanged: (v) =>
                          c.edit((x) => x.copyWith(shortDescription: v)),
                      decoration: InputDecoration(labelText: l.bizFShort),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldDetails'),
                      controller: _details,
                      maxLength: 2000,
                      maxLines: 4,
                      onChanged: (v) => c.edit((x) => x.copyWith(details: v)),
                      decoration: InputDecoration(labelText: l.bizFDetails),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldLink'),
                      controller: _link,
                      keyboardType: TextInputType.url,
                      onChanged: (v) => c.edit((x) => x.copyWith(linkUrl: v)),
                      decoration: InputDecoration(
                        labelText: l.bizFLink,
                        hintText: 'https://',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        BusinessLogo(
                          name: d.name,
                          logoKey: d.logoKey,
                          bytes: d.logoBytes,
                          size: 64,
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(l.bizFLogo)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8, runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          key: const Key('bizLogoPick'),
                          icon: const Icon(Icons.image_outlined),
                          onPressed: state.uploadingLogo ? null : c.pickLogo,
                          label: Text(l.bizFLogoPick),
                        ),
                        if (d.logoKey != null)
                          TextButton(
                            key: const Key('bizLogoRemove'),
                            onPressed: c.removeLogo,
                            child: Text(l.bizFLogoRemove),
                          ),
                        if (state.uploadingLogo)
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldCity'),
                      controller: _city,
                      onChanged: (v) => c.edit((x) => x.copyWith(city: v)),
                      decoration: InputDecoration(labelText: l.bizFCity),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldEmail'),
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (v) =>
                          c.edit((x) => x.copyWith(contactEmail: v)),
                      decoration: InputDecoration(labelText: l.bizFEmail),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('bizFieldPhone'),
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      onChanged: (v) =>
                          c.edit((x) => x.copyWith(contactPhone: v)),
                      decoration: InputDecoration(labelText: l.bizFPhone),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      key: const Key('bizFieldShow'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.bizFShowContact),
                      value: d.showContact,
                      onChanged: (v) =>
                          c.edit((x) => x.copyWith(showContact: v)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l.bizFPreview,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    BusinessCard(
                      listing: preview,
                      preview: true,
                      previewBytes: d.logoBytes,
                    ),
                    const SizedBox(height: 8),
                    Text(l.bizFReviewNote, key: const Key('bizReviewNote')),
                    for (final i in state.issues)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          businessIssueText(l, i),
                          key: Key('bizIssue-${i.name}'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    if (state.error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          businessErrorText(l, state.error!),
                          key: const Key('bizError'),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    if (state.submitted)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(l.bizFSaved, key: const Key('bizSent')),
                      ),
                    const SizedBox(height: 12),
                    BusyButton(
                      key: const Key('bizSubmit'),
                      busy: state.submitting,
                      label: l.bizFSubmit,
                      onPressed: () async {
                        final ok = await c.submit();
                        if (ok && context.mounted) {
                          showFeedback(context, l.bizFSaved);
                          context.go('/business/mine');
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
