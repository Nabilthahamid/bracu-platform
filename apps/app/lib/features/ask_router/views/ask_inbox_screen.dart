import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ask_controllers.dart';
import '../models/ask_models.dart';
import 'ask_text.dart';

/// For alumni: questions sent to them, and the switches that control how many arrive.
class AskInboxScreen extends ConsumerStatefulWidget {
  const AskInboxScreen({super.key});

  @override
  ConsumerState<AskInboxScreen> createState() => _State();
}

class _State extends ConsumerState<AskInboxScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(askInboxControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(askInboxControllerProvider);
    final ctl = ref.read(askInboxControllerProvider.notifier);
    final set = s.settings;
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => context.go('/account')), title: Text(l.routerInboxTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (s.loading && set == null) const LinearProgressIndicator(),
          if (s.error != null)
            Text(askErrorText(l, s.error!), key: const Key('askError'), style: TextStyle(color: Theme.of(context).colorScheme.error)),
          if (set != null) ...[
            SwitchListTile(
              key: const Key('askMentoring'),
              title: Text(l.routerMentoring),
              subtitle: Text(l.routerMentoringSub),
              value: set.mentoring,
              onChanged: (v) => ctl.save(set.copyWith(mentoring: v)),
            ),
            SwitchListTile(
              key: const Key('askPause'),
              title: Text(l.routerPause),
              value: set.paused,
              onChanged: set.mentoring ? (v) => ctl.save(set.copyWith(paused: v)) : null,
            ),
            ListTile(
              title: Text(l.routerWeekly('${set.weeklyLimit}')),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    key: const Key('askLess'),
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: set.weeklyLimit > 1 ? () => ctl.save(set.copyWith(weeklyLimit: set.weeklyLimit - 1)) : null,
                  ),
                  IconButton(
                    key: const Key('askMore'),
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: set.weeklyLimit < 10 ? () => ctl.save(set.copyWith(weeklyLimit: set.weeklyLimit + 1)) : null,
                  ),
                ],
              ),
            ),
            if (!set.hasConsent)
              Card(
                key: const Key('askNeedConsent'),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.routerNeedConsent),
                      const SizedBox(height: 8),
                      TextButton(onPressed: () => context.push('/privacy'), child: Text(l.routerOpenPrivacy)),
                    ],
                  ),
                ),
              ),
            const Divider(height: 32),
            if (s.offers.isEmpty) EmptyState(key: const Key('askEmpty'), icon: Icons.mark_email_unread_outlined, title: l.routerEmpty),
            for (final o in s.offers) _offer(l, o, s.busy, ctl),
          ],
        ],
      ),
    );
  }

  Widget _offer(AppLocalizations l, AskOffer o, bool busy, AskInboxController ctl) => Card(
    key: Key('offer-${o.routeId}'),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(o.title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(o.reason),
          const SizedBox(height: 4),
          Text(
            switch (o.status) {
              'offered' => l.routerHoursLeft('${o.hoursLeft(DateTime.now())}'),
              'accepted' => l.routerYouAccepted,
              'declined' => l.routerYouDeclined,
              _ => l.routerExpired,
            },
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: [
              if (o.isOpen) ...[
                FilledButton(
                  key: Key('accept-${o.routeId}'),
                  onPressed: busy
                      ? null
                      : () async {
                          if (await ctl.respond(o.routeId, true) && mounted) context.push('/forum/${o.questionId}');
                        },
                  child: Text(l.routerAccept),
                ),
                OutlinedButton(
                  key: Key('decline-${o.routeId}'),
                  onPressed: busy ? null : () => ctl.respond(o.routeId, false),
                  child: Text(l.routerDecline),
                ),
              ],
              if (o.status != 'declined')
                TextButton(
                  key: Key('open-${o.routeId}'),
                  onPressed: () => context.push('/forum/${o.questionId}'),
                  child: Text(l.routerRead),
                ),
            ],
          ),
        ],
      ),
    ),
  );
}
