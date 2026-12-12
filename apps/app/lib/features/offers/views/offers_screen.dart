import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/brand_widgets.dart';
import '../../../core/widgets/interactive_widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../opportunities/views/opportunity_text.dart';
import '../controllers/offers_controller.dart';
import '../models/offer_settings.dart';

/// "What I offer" (alumni): what students may ask you for.
class OffersScreen extends ConsumerStatefulWidget {
  const OffersScreen({super.key});

  @override
  ConsumerState<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends ConsumerState<OffersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(offersControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(offersControllerProvider);
    final c = ref.read(offersControllerProvider.notifier);
    final s = state.settings;
    Widget sw(
      String key,
      String title,
      String sub,
      bool value,
      OfferSettings Function(OfferSettings, bool) set,
    ) => Card(
      child: SwitchListTile(
        key: Key(key),
        title: Text(title),
        subtitle: Text(sub),
        value: value,
        onChanged: (v) => c.change((x) => set(x, v)),
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l.offersTitle),
        leading: BackButton(onPressed: () => context.go('/account')),
      ),
      body: state.loading
          ? const SkeletonList()
          : SingleChildScrollView(
              child: PageBody(
                maxWidth: 720,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Text(l.offersHelp),
                    const SizedBox(height: 8),
                    sw(
                      'offerReferrals',
                      l.offerReferrals,
                      l.offerReferralsSub,
                      s.referrals,
                      (x, v) => x.copyWith(referrals: v),
                    ),
                    sw(
                      'offerMeetings',
                      l.offerMeetings,
                      l.offerMeetingsSub,
                      s.officeHours,
                      (x, v) => x.copyWith(officeHours: v),
                    ),
                    sw(
                      'offerMentoring',
                      l.offerMentoring,
                      l.offerMentoringSub,
                      s.mentoring,
                      (x, v) => x.copyWith(mentoring: v),
                    ),
                    sw(
                      'offerResume',
                      l.offerResumeReview,
                      l.offerResumeReviewSub,
                      s.resumeReview,
                      (x, v) => x.copyWith(resumeReview: v),
                    ),
                    sw(
                      'offerTalks',
                      l.offerTalks,
                      l.offerTalksSub,
                      s.talks,
                      (x, v) => x.copyWith(talks: v),
                    ),
                    const SizedBox(height: 8),
                    if (state.error != null)
                      Text(
                        opportunityErrorText(l, state.error!),
                        key: const Key('opError'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    if (state.saved)
                      Text(l.offersSaved, key: const Key('offersSaved')),
                    const SizedBox(height: 8),
                    FilledButton(
                      key: const Key('offersSave'),
                      onPressed: state.saving ? null : c.save,
                      child: Text(l.offersSave),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
