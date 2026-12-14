import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../notifications/views/notification_bell.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/opportunity_list_controller.dart';
import '../models/opportunity.dart';
import '../models/opportunity_states.dart';
import 'opportunity_text.dart';
import 'opportunity_tile.dart';

/// Section a: the list. Type chips, a filter sheet, search, sort by newest or deadline.
class OpportunityListScreen extends ConsumerStatefulWidget {
  const OpportunityListScreen({super.key});

  @override
  ConsumerState<OpportunityListScreen> createState() =>
      _OpportunityListScreenState();
}

class _OpportunityListScreenState extends ConsumerState<OpportunityListScreen> {
  final _search = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
        ref.read(opportunityListControllerProvider.notifier).loadMore();
      }
    });
    Future.microtask(
      () => ref.read(opportunityListControllerProvider.notifier).load(),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _filters() async {
    final l = AppLocalizations.of(context);
    final f = ref.read(opportunityListControllerProvider).filters;
    final loc = TextEditingController(text: f.location);
    var remote = f.remote == true;
    var referral = f.hasReferral;
    var soon = f.deadlineSoon;
    final ctrl = ref.read(opportunityListControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            16 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.opFilters, style: Theme.of(ctx).textTheme.titleMedium),
              TextField(
                key: const Key('opFilterLocation'),
                controller: loc,
                decoration: InputDecoration(labelText: l.opLocation),
              ),
              SwitchListTile(
                key: const Key('opFilterRemote'),
                title: Text(l.opRemote),
                value: remote,
                onChanged: (v) => setSheet(() => remote = v),
              ),
              SwitchListTile(
                key: const Key('opFilterReferral'),
                title: Text(l.opHasReferral),
                value: referral,
                onChanged: (v) => setSheet(() => referral = v),
              ),
              SwitchListTile(
                key: const Key('opFilterSoon'),
                title: Text(l.opDeadlineSoon),
                value: soon,
                onChanged: (v) => setSheet(() => soon = v),
              ),
              Row(
                children: [
                  TextButton(
                    key: const Key('opFilterClear'),
                    onPressed: () {
                      Navigator.pop(ctx);
                      ctrl.clearFilters();
                    },
                    child: Text(l.opClear),
                  ),
                  const Spacer(),
                  FilledButton(
                    key: const Key('opFilterApply'),
                    onPressed: () {
                      Navigator.pop(ctx);
                      ctrl.applyFilters(
                        remote: remote ? true : null,
                        location: loc.text,
                        hasReferral: referral,
                        deadlineSoon: soon,
                      );
                    },
                    child: Text(l.opApplyFilters),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    loc.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(opportunityListControllerProvider);
    final ctrl = ref.read(opportunityListControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.opTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
        actions: [
          const NotificationBell(),
          IconButton(
            key: const Key('opFilterButton'),
            tooltip: l.opFilters,
            icon: const Icon(Icons.tune),
            onPressed: _filters,
          ),
          IconButton(
            key: const Key('opMine'),
            tooltip: l.opMyPosts,
            icon: const Icon(Icons.list_alt),
            onPressed: () => context.go('/opportunities/mine'),
          ),
        ],
      ),
      floatingActionButton: state.canPost
          ? FloatingActionButton.extended(
              key: const Key('opPostButton'),
              onPressed: () => context.go('/opportunities/post'),
              icon: const Icon(Icons.add),
              label: Text(l.opPostButton),
            )
          : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: TextField(
                  key: const Key('opSearch'),
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l.opSearchHint,
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onSubmitted: ctrl.setQuery,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    for (final t in OpportunityType.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: FilterChip(
                          key: Key('opChip-${t.name}'),
                          label: Text(opportunityTypeText(l, t)),
                          selected: state.filters.type == t,
                          onSelected: (_) => ctrl.setType(t),
                        ),
                      ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      key: const Key('opSortNewest'),
                      label: Text(l.opSortNewest),
                      selected: state.filters.sort == OpportunitySort.newest,
                      onSelected: (_) => ctrl.setSort(OpportunitySort.newest),
                    ),
                    const SizedBox(width: 6),
                    ChoiceChip(
                      key: const Key('opSortDeadline'),
                      label: Text(l.opSortDeadline),
                      selected: state.filters.sort == OpportunitySort.deadline,
                      onSelected: (_) => ctrl.setSort(OpportunitySort.deadline),
                    ),
                  ],
                ),
              ),
              Expanded(child: _body(l, state, ctrl)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(
    AppLocalizations l,
    OpportunityListState state,
    OpportunityListController ctrl,
  ) {
    if (state.loading && state.items.isEmpty) return const SkeletonList();
    if (state.error != null && state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              opportunityErrorText(l, state.error!),
              key: const Key('opError'),
            ),
            TextButton(
              key: const Key('opRetry'),
              onPressed: ctrl.refresh,
              child: Text(l.opRetry),
            ),
          ],
        ),
      );
    }
    if (state.items.isEmpty) {
      return EmptyState(
        key: const Key('opEmpty'),
        icon: Icons.work_outline,
        title: l.opEmpty,
      );
    }
    return RefreshIndicator(
      onRefresh: ctrl.refresh,
      child: ListView.builder(
        controller: _scroll,
        padding: const EdgeInsets.all(12),
        itemCount: state.items.length + (state.loadingMore ? 1 : 0),
        itemBuilder: (_, i) => i >= state.items.length
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(),
                ),
              )
            : StaggerIn(
                index: i,
                child: Pressable(child: OpportunityTile(item: state.items[i])),
              ),
      ),
    );
  }
}
