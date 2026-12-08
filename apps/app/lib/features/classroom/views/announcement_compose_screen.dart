import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/classroom_controllers.dart';
import 'class_text.dart';

class AnnouncementComposeScreen extends ConsumerStatefulWidget {
  const AnnouncementComposeScreen({super.key, required this.classId});
  final String classId;

  @override
  ConsumerState<AnnouncementComposeScreen> createState() => _State();
}

class _State extends ConsumerState<AnnouncementComposeScreen> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  bool _pin = false;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final ok = await ref.read(announcementControllerProvider.notifier).post(
      widget.classId,
      _title.text,
      _body.text,
      pinned: _pin,
    );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = ref.watch(announcementControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.clsNewAnnouncement)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('annTitle'),
            controller: _title,
            maxLength: 200,
            decoration: InputDecoration(labelText: l.clsAnnTitle),
          ),
          TextField(
            key: const Key('annBody'),
            controller: _body,
            maxLength: 4000,
            minLines: 4,
            maxLines: 10,
            decoration: InputDecoration(labelText: l.clsAnnBody),
          ),
          SwitchListTile(
            value: _pin,
            onChanged: (v) => setState(() => _pin = v),
            title: Text(l.clsPinned),
          ),
          ClassErrorLine(s.error),
          BusyButton(key: const Key('annPost'), label: l.clsPost, busy: s.busy, onPressed: _post),
        ],
      ),
    );
  }
}
