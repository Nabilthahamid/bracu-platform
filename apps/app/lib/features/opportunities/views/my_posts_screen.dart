import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/my_posts_controller.dart';
import '../models/opportunity.dart';
import 'opportunity_text.dart';

/// Section d: the poster's posts with a status chip, the rejection reason, Edit and Close.
class MyPostsScreen extends ConsumerStatefulWidget {
  const MyPostsScreen({super.key});

  @override
  ConsumerState<MyPostsScreen> createState() => _MyPostsScreenState();
}

class _MyPostsScreenState extends ConsumerState<MyPostsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(myPostsControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(myPostsControllerProvider);
    final ctrl = ref.read(myPostsControllerProvider.notifier);
    final items = ctrl.visible;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.opMyPosts),
        leading: BackButton(onPressed: () => context.go('/opportunities')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Wrap(
                spacing: 6, runSpacing: 6,
                children: [
                  for (final s in [PostStatus.pending, PostStatus.approved, PostStatus.rejected, PostStatus.closed])
                    FilterChip(
                      key: Key('mpChip-${s.name}'),
                      label: Text(postStatusText(l, s)),
                      selected: state.filter == s,
                      onSelected: (_) => ctrl.setFilter(s),
                    ),
                ],
              ),
              Expanded(
                child: state.loading
                    ? const SkeletonList()
                    : state.error != null
                    ? Center(child: Text(opportunityErrorText(l, state.error!), key: const Key('opError')))
                    : items.isEmpty
                    ? EmptyState(key: const Key('mpEmpty'), icon: Icons.work_outline, title: l.opMyPostsEmpty)
                    : ListView(
                        padding: const EdgeInsets.all(12),
                        children: [
                          for (final o in items)
                            Card(
                              key: Key('mp-${o.id}'),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(o.title, style: Theme.of(context).textTheme.titleMedium),
                                    const SizedBox(height: 4),
                                    Chip(
                                      key: Key('mpStatus-${o.id}'),
                                      label: Text(postStatusText(l, o.status)),
                                    ),
                                    if (o.status == PostStatus.rejected && (o.rejectReason ?? '').isNotEmpty)
                                      Text(l.opRejectedBecause(o.rejectReason!), key: Key('mpReason-${o.id}')),
                                    if (o.status == PostStatus.pending) Text(l.opWaitingReview),
                                    Row(
                                      children: [
                                        if (o.status != PostStatus.closed && o.status != PostStatus.removed)
                                          TextButton(
                                            key: Key('mpEdit-${o.id}'),
                                            onPressed: () => context.go('/opportunities/edit', extra: o),
                                            child: Text(l.opEdit),
                                          ),
                                        if (o.status != PostStatus.closed && o.status != PostStatus.removed)
                                          TextButton(
                                            key: Key('mpClose-${o.id}'),
                                            onPressed: () => ctrl.close(o.id),
                                            child: Text(l.opClosePost),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
