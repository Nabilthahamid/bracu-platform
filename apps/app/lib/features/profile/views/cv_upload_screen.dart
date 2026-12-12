import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/cv_upload_controller.dart';
import '../controllers/profile_controller.dart';
import 'section_scaffold.dart';

/// Section 11: CV upload. PDF only, up to 5 MB, stored privately, opened only through a
/// link that works for 60 seconds. Other members never see it.
class CvUploadScreen extends ConsumerStatefulWidget {
  const CvUploadScreen({super.key});

  @override
  ConsumerState<CvUploadScreen> createState() => _CvUploadScreenState();
}

class _CvUploadScreenState extends ConsumerState<CvUploadScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (ref.read(profileControllerProvider).bundle == null) {
        ref.read(profileControllerProvider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cv = ref.watch(cvUploadControllerProvider);
    final hasCv =
        cv.fileId != null ||
        ref.watch(profileControllerProvider).bundle?.profile?.cvFileId != null;
    final c = ref.read(cvUploadControllerProvider.notifier);
    return SectionScaffold(
      title: l.pfSecCv,
      onBack: () => context.go('/profile'),
      children: [
        Text(l.pfCvRules),
        const SizedBox(height: 12),
        SectionMessages(
          saved: cv.uploaded,
          fieldError: cv.fieldError,
          failure: cv.failure,
        ),
        Text(
          hasCv ? l.pfCvHave : l.pfCvNone,
          key: const Key('cvStatus'),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12, runSpacing: 12,
          children: [
            FilledButton.icon(
              key: const Key('cvUpload'),
              onPressed: cv.uploading ? null : c.pickAndUpload,
              icon: const Icon(Icons.upload_file),
              label: Text(hasCv ? l.pfCvReplace : l.pfCvUpload),
            ),
            if (hasCv)
              OutlinedButton.icon(
                key: const Key('cvOpen'),
                onPressed: c.open,
                icon: const Icon(Icons.open_in_new),
                label: Text(l.pfCvOpen),
              ),
          ],
        ),
        if (cv.uploading)
          const Padding(
            padding: EdgeInsets.only(top: 12),
            child: LinearProgressIndicator(),
          ),
        const SizedBox(height: 16),
        Text(
          l.pfCvAutofillNote,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        TextButton(
          key: const Key('cvToImport'),
          onPressed: () => context.go('/profile/resume'),
          child: Text(l.importResumeButton),
        ),
      ],
    );
  }
}
