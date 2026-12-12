import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/ask_controller.dart';
import '../models/forum_states.dart';
import 'forum_error_text.dart';

/// The "Ask a question" form. Checks the limits as you type, offers an anonymous switch
/// with a plain explanation, and has no private option (private questions are not in this
/// version).
class AskQuestionScreen extends ConsumerStatefulWidget {
  const AskQuestionScreen({super.key});

  @override
  ConsumerState<AskQuestionScreen> createState() => _AskQuestionScreenState();
}

class _AskQuestionScreenState extends ConsumerState<AskQuestionScreen> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  bool _anonymous = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(askControllerProvider.notifier).loadTags());
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  void _check() => ref
      .read(askControllerProvider.notifier)
      .validate(_title.text, _body.text);

  Future<void> _submit() async {
    final id = await ref
        .read(askControllerProvider.notifier)
        .submit(title: _title.text, body: _body.text, isAnonymous: _anonymous);
    if (id != null && mounted) context.go('/forum/$id');
  }

  String? _issueText(AppLocalizations l, Set<AskIssue> issues, AskIssue a) =>
      issues.contains(a)
      ? switch (a) {
          AskIssue.titleTooShort => l.askTitleTooShort,
          AskIssue.titleTooLong => l.askTitleTooLong,
          AskIssue.bodyTooLong => l.askBodyTooLong,
          AskIssue.tooManyTags => l.askTooManyTags,
        }
      : null;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(askControllerProvider);
    final titleIssue =
        _issueText(l, state.issues, AskIssue.titleTooShort) ??
        _issueText(l, state.issues, AskIssue.titleTooLong);
    final bodyIssue = _issueText(l, state.issues, AskIssue.bodyTooLong);
    final tagIssue = _issueText(l, state.issues, AskIssue.tooManyTags);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.askTitle),
        leading: BackButton(onPressed: () => context.go('/forum')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                key: const Key('askTitleField'),
                controller: _title,
                onChanged: (_) => _check(),
                decoration: InputDecoration(
                  labelText: l.askTitleLabel,
                  errorText: titleIssue,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                key: const Key('askBodyField'),
                controller: _body,
                onChanged: (_) => _check(),
                minLines: 4,
                maxLines: 10,
                decoration: InputDecoration(
                  labelText: l.askBodyLabel,
                  errorText: bodyIssue,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l.askTagsLabel,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: [
                  for (final t in state.tags)
                    FilterChip(
                      key: Key('askTag-${t.id}'),
                      label: Text(t.name),
                      selected: state.selectedTagIds.contains(t.id),
                      onSelected: (_) {
                        ref
                            .read(askControllerProvider.notifier)
                            .toggleTag(t.id);
                      },
                    ),
                ],
              ),
              if (tagIssue != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    tagIssue,
                    key: const Key('askTagIssue'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              SwitchListTile(
                key: const Key('askAnonymousSwitch'),
                contentPadding: EdgeInsets.zero,
                title: Text(l.askAnonymousLabel),
                subtitle: Text(
                  l.askAnonymousExplain,
                  key: const Key('askAnonymousExplain'),
                ),
                value: _anonymous,
                onChanged: (v) => setState(() => _anonymous = v),
              ),
              if (state.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    forumErrorText(l, state.error!),
                    key: const Key('askError'),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              FilledButton(
                key: const Key('askSubmit'),
                onPressed: state.submitting ? null : _submit,
                child: state.submitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l.askSubmit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
