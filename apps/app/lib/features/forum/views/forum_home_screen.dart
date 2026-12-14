import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../notifications/views/notification_bell.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/forum_list_controller.dart';
import '../models/forum_states.dart';
import 'forum_error_text.dart';
import 'question_tile.dart';
import '../../../core/widgets/interactive_widgets.dart';

/// The forum front page: Newest / Top / Unanswered tabs, a search box, tag chips and an
/// endless list. It talks only to [forumListControllerProvider].
class ForumHomeScreen extends ConsumerStatefulWidget {
  const ForumHomeScreen({super.key});

  @override
  ConsumerState<ForumHomeScreen> createState() => _ForumHomeScreenState();
}

class _ForumHomeScreenState extends ConsumerState<ForumHomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  final _search = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: QuestionSort.values.length, vsync: this)
      ..addListener(() {
        if (!_tabs.indexIsChanging) {
          ref
              .read(forumListControllerProvider.notifier)
              .setSort(QuestionSort.values[_tabs.index]);
        }
      });
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 300) {
        ref.read(forumListControllerProvider.notifier).loadMore();
      }
    });
    Future.microtask(
      () => ref.read(forumListControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _tabs.dispose();
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(forumListControllerProvider);
    final notifier = ref.read(forumListControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.forumTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
        actions: const [NotificationBell(), SizedBox(width: 8)],
        bottom: TabBar(
          key: const Key('forumTabs'),
          controller: _tabs,
          tabs: [
            Tab(key: const Key('tabNewest'), text: l.forumTabNewest),
            Tab(key: const Key('tabTop'), text: l.forumTabTop),
            Tab(key: const Key('tabUnanswered'), text: l.forumTabUnanswered),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('askFab'),
        onPressed: () => context.go('/forum/ask'),
        icon: const Icon(Icons.edit_outlined),
        label: Text(l.forumAskButton),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  key: const Key('forumSearch'),
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l.forumSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: state.query.isEmpty
                        ? null
                        : IconButton(
                            key: const Key('clearSearch'),
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _search.clear();
                              notifier.setQuery('');
                            },
                          ),
                  ),
                  onSubmitted: notifier.setQuery,
                ),
              ),
              if (state.tags.isNotEmpty)
                SizedBox(
                  height: 56,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      for (final t in state.tags)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: FilterChip(
                            key: Key('tag-${t.id}'),
                            label: Text(t.name),
                            selected: state.tagId == t.id,
                            onSelected: (_) => notifier.setTag(t.id),
                          ),
                        ),
                    ],
                  ),
                ),
              Expanded(child: _body(context, l, state, notifier)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l,
    ForumListState state,
    ForumListController notifier,
  ) {
    if (state.loading && state.items.isEmpty) return const SkeletonList();
    if (state.error != null && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              forumErrorText(l, state.error!),
              key: const Key('forumError'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              key: const Key('forumRetry'),
              onPressed: notifier.refresh,
              child: Text(l.forumRetry),
            ),
          ],
        ),
      );
    }
    if (state.items.isEmpty) {
      final filtered = state.query.isNotEmpty || state.tagId != null;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            filtered ? l.forumEmptySearch : l.forumEmpty,
            key: const Key('forumEmpty'),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: notifier.refresh,
      child: ListView.builder(
        key: const Key('forumList'),
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        itemCount: state.items.length + (state.loadingMore ? 1 : 0),
        itemBuilder: (context, i) {
          if (i >= state.items.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final q = state.items[i];
          return QuestionTile(
            key: Key('question-${q.id}'),
            question: q,
            onTap: () => context.go('/forum/${q.id}'),
          );
        },
      ),
    );
  }
}
