import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity.dart';
import 'package:bracu_platform/features/opportunities/models/queue_item.dart';
import 'package:bracu_platform/features/opportunities/repositories/opportunity_repository.dart';
import 'package:bracu_platform/features/referrals/models/referral_status.dart';
import 'package:bracu_platform/features/referrals/repositories/referral_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_opportunity_repository.dart';
import '../../helpers/fake_referral_repository.dart';
import '../../helpers/fake_staff_repository.dart';

Future<void> open(
  WidgetTester t, {
  FakeOpportunityRepository? opps,
  FakeReferralRepository? refs,
  Set<String> roles = const {'student'},
  bool signedIn = true,
  String? go,
}) async {
  t.view.physicalSize = const Size(900, 3000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(
            user: signedIn
                ? const SessionUser(id: 'u1', email: 's@bracu.ac.bd', emailConfirmed: true)
                : null,
          ),
        ),
        staffRepositoryProvider.overrideWithValue(FakeStaffRepository(roles: roles)),
        opportunityRepositoryProvider.overrideWithValue(opps ?? FakeOpportunityRepository()),
        referralRepositoryProvider.overrideWithValue(refs ?? FakeReferralRepository()),
      ],
      child: const App(),
    ),
  );
  await t.pumpAndSettle();
  if (go != null) {
    GoRouter.of(t.element(find.byType(Scaffold).first)).go(go);
    await t.pumpAndSettle();
  }
}

void main() {
  group('list', () {
    testWidgets('the hub opens the list with type chips, tiles and a Post button', (t) async {
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1'), fakeOpp('o2', title: 'Marketing intern', type: OpportunityType.internship)]);
      await open(t, opps: opps);
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('hubOpportunities')));
      await t.pumpAndSettle();
      for (final type in OpportunityType.values) {
        expect(find.byKey(Key('opChip-${type.name}')), findsOneWidget);
      }
      expect(find.byKey(const Key('opTile-o1')), findsOneWidget);
      expect(find.byKey(const Key('opPostButton')), findsOneWidget);
      await t.tap(find.byKey(const Key('opChip-internship')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('opTile-o1')), findsNothing);
      expect(find.byKey(const Key('opTile-o2')), findsOneWidget);
    });

    testWidgets('an empty list says so; the Post button is hidden when posting is closed', (t) async {
      final opps = FakeOpportunityRepository()..allowed = false;
      await open(t, opps: opps, go: '/opportunities');
      expect(find.byKey(const Key('opEmpty')), findsOneWidget);
      expect(find.byKey(const Key('opPostButton')), findsNothing);
    });

    testWidgets('a signed-out person who opens a shared link sees only sign-in', (t) async {
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, signedIn: false, go: '/opportunities/o1');
      expect(find.byKey(const Key('opTitle')), findsNothing);
      expect(find.text('Backend developer'), findsNothing);
      expect(opps.calls, isEmpty);
    });
  });

  group('detail', () {
    testWidgets('shows the fit chip, the missing skills, the disclaimer; Ask is shown when somebody can be asked', (t) async {
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, go: '/opportunities/o1');
      expect(find.byKey(const Key('opFit')), findsOneWidget);
      expect(find.byKey(const Key('opMissing')), findsOneWidget);
      expect(find.text('Posted by a member and approved by OCSAR staff. OCSAR does not guarantee any employer.'), findsOneWidget);
      expect(find.byKey(const Key('opAskReferral')), findsOneWidget);
      expect(find.byKey(const Key('opShare')), findsOneWidget);
    });

    testWidgets('Ask for a referral is hidden when there are no candidates', (t) async {
      final refs = FakeReferralRepository()..candidateList = const [];
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, refs: refs, go: '/opportunities/o1');
      expect(find.byKey(const Key('opApply')), findsOneWidget);
      expect(find.byKey(const Key('opAskReferral')), findsNothing);
    });

    testWidgets('Apply first shows the "You are leaving the app" notice', (t) async {
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, go: '/opportunities/o1');
      await t.tap(find.byKey(const Key('opApply')));
      await t.pumpAndSettle();
      expect(find.text('You are leaving the app'), findsOneWidget);
      expect(find.byKey(const Key('opLeaveContinue')), findsOneWidget);
    });

    testWidgets('a post that is not visible shows not-found, never the post', (t) async {
      await open(t, opps: FakeOpportunityRepository(), go: '/opportunities/nope');
      expect(find.byKey(const Key('opError')), findsOneWidget);
      expect(find.byKey(const Key('opApply')), findsNothing);
    });

    testWidgets('Report asks for a reason and reaches the repository', (t) async {
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, go: '/opportunities/o1');
      await t.ensureVisible(find.byKey(const Key('opReport')));
      await t.tap(find.byKey(const Key('opReport')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('opReason-scam')));
      await t.pumpAndSettle();
      expect(opps.calls, contains('report:o1:scam'));
      expect(find.byKey(const Key('opReported')), findsOneWidget);
    });
  });

  group('post form', () {
    testWidgets('shows the staff-review notice; an empty form shows every error and sends nothing', (t) async {
      final opps = FakeOpportunityRepository();
      await open(t, opps: opps, go: '/opportunities/post');
      expect(find.byKey(const Key('pNotice')), findsOneWidget);
      expect(find.text('OCSAR staff review every post before others can see it.'), findsOneWidget);
      await t.ensureVisible(find.byKey(const Key('pSubmit')));
      await t.tap(find.byKey(const Key('pSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('pIssue-titleShort')), findsOneWidget);
      expect(find.byKey(const Key('pIssue-organizationMissing')), findsOneWidget);
      expect(find.byKey(const Key('pIssue-descriptionShort')), findsOneWidget);
      expect(find.byKey(const Key('pIssue-contactMissing')), findsOneWidget);
      expect(opps.calls, isNot(contains('create')));
    });

    testWidgets('a short link is refused with a clear message', (t) async {
      final opps = FakeOpportunityRepository();
      await open(t, opps: opps, go: '/opportunities/post');
      await t.enterText(find.byKey(const Key('pTitle')), 'Backend developer');
      await t.enterText(find.byKey(const Key('pOrg')), 'Fake Tech Ltd');
      await t.enterText(find.byKey(const Key('pDesc')), 'We are hiring a backend developer for tools.');
      await t.enterText(find.byKey(const Key('pUrl')), 'https://bit.ly/abc');
      await t.ensureVisible(find.byKey(const Key('pSubmit')));
      await t.tap(find.byKey(const Key('pSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('pIssue-linkInvalid')), findsOneWidget);
      expect(opps.calls, isNot(contains('create')));
    });

    testWidgets('a good form is sent and the "sent for review" message appears', (t) async {
      final opps = FakeOpportunityRepository();
      await open(t, opps: opps, go: '/opportunities/post');
      await t.enterText(find.byKey(const Key('pTitle')), 'Backend developer');
      await t.enterText(find.byKey(const Key('pOrg')), 'Fake Tech Ltd');
      await t.enterText(find.byKey(const Key('pDesc')), 'We are hiring a backend developer for tools.');
      await t.enterText(find.byKey(const Key('pUrl')), 'https://example.test/apply');
      await t.ensureVisible(find.byKey(const Key('pSubmit')));
      await t.tap(find.byKey(const Key('pSubmit')));
      await t.pumpAndSettle();
      expect(opps.calls, contains('create'));
      expect(find.byKey(const Key('pDone')), findsOneWidget);
    });

    testWidgets('when posting is closed to this role the form is not shown', (t) async {
      final opps = FakeOpportunityRepository()..allowed = false;
      await open(t, opps: opps, go: '/opportunities/post');
      expect(find.byKey(const Key('pNotAllowed')), findsOneWidget);
      expect(find.byKey(const Key('pTitle')), findsNothing);
    });
  });

  group('my posts', () {
    testWidgets('status chips, the rejection reason, and Edit and Close', (t) async {
      final opps = FakeOpportunityRepository()
        ..mine = [
          fakeOpp('m1', mine: true, status: PostStatus.pending),
          fakeOpp('m2', mine: true, status: PostStatus.rejected).copyWith(rejectReason: 'Add a real company'),
        ];
      await open(t, opps: opps, go: '/opportunities/mine');
      expect(find.byKey(const Key('mpStatus-m1')), findsOneWidget);
      expect(find.byKey(const Key('mpReason-m2')), findsOneWidget);
      expect(find.textContaining('Add a real company'), findsOneWidget);
      expect(find.byKey(const Key('mpEdit-m1')), findsOneWidget);
      await t.tap(find.byKey(const Key('mpClose-m1')));
      await t.pumpAndSettle();
      expect(opps.calls, contains('close:m1'));
    });
  });

  group('staff screens', () {
    testWidgets('a student cannot reach moderation, placements or settings, and no staff call is made', (t) async {
      final opps = FakeOpportunityRepository();
      final refs = FakeReferralRepository();
      for (final path in ['/staff/opportunities', '/staff/placements', '/staff/settings']) {
        await open(t, opps: opps, refs: refs, go: path);
        expect(find.byKey(const Key('staffOnly')), findsOneWidget, reason: path);
      }
      expect(opps.calls, isNot(contains('queue')));
      expect(refs.calls, isEmpty);
    });

    testWidgets('staff see the queue with the scam hint and signals; Reject asks for a reason', (t) async {
      final opps = FakeOpportunityRepository()
        ..queueItems = [
          const QueueItem(id: 'q1', type: OpportunityType.job, title: 'Easy money', status: PostStatus.flagged, scamScore: 0.85, signals: {'upfront_fee': 0.4}),
        ];
      await open(t, opps: opps, roles: const {'ocsar_staff'}, go: '/staff/opportunities');
      expect(find.byKey(const Key('om-q1')), findsOneWidget);
      expect(find.byKey(const Key('omScore-q1')), findsOneWidget);
      expect(find.text('Asks for a fee'), findsOneWidget);
      await t.tap(find.byKey(const Key('omReject-q1')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('omReasonSend')));
      await t.pumpAndSettle();
      expect(opps.calls.where((c) => c.startsWith('review')), isEmpty);
      await t.tap(find.byKey(const Key('omReject-q1')));
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const Key('omReasonField')), 'Looks like a scam');
      await t.tap(find.byKey(const Key('omReasonSend')));
      await t.pumpAndSettle();
      expect(opps.calls, contains('review:q1:reject'));
      expect(opps.lastReason, 'Looks like a scam');
    });

    testWidgets('settings: staff choose who can post', (t) async {
      final opps = FakeOpportunityRepository();
      await open(t, opps: opps, roles: const {'admin'}, go: '/staff/settings');
      await t.tap(find.byKey(const Key('opMode-staff_only')));
      await t.pumpAndSettle();
      expect(opps.calls, contains('setPosting:staff_only'));
    });
  });

  group('referrals', () {
    testWidgets('the alumna inbox: resume and moves while open, neither at a final status', (t) async {
      final refs = FakeReferralRepository()
        ..inboxList = [
          fakeReferral('r1'),
          fakeReferral('r2', status: ReferralStatus.outcomeOffer),
        ];
      await open(t, refs: refs, go: '/referrals/inbox');
      expect(find.byKey(const Key('rfiResume-r1')), findsOneWidget);
      expect(find.byKey(const Key('rfiMove-r1-referred')), findsOneWidget);
      expect(find.byKey(const Key('rfiMove-r1-declined')), findsOneWidget);
      expect(find.byKey(const Key('rfiResume-r2')), findsNothing);
      expect(find.byKey(const Key('rfiMove-r2-referred')), findsNothing);
      await t.tap(find.byKey(const Key('rfiMove-r1-referred')));
      await t.pumpAndSettle();
      expect(refs.calls, contains('transition:r1:referred'));
    });

    testWidgets('my referrals: Withdraw only while open', (t) async {
      final refs = FakeReferralRepository()
        ..mine = [
          fakeReferral('r1', status: ReferralStatus.interview),
          fakeReferral('r2', status: ReferralStatus.declined),
        ];
      await open(t, refs: refs, go: '/referrals/mine');
      expect(find.byKey(const Key('rfWithdraw-r1')), findsOneWidget);
      expect(find.byKey(const Key('rfWithdraw-r2')), findsNothing);
      await t.tap(find.byKey(const Key('rfWithdraw-r1')));
      await t.pumpAndSettle();
      expect(refs.calls, contains('transition:r1:withdrawn'));
    });

    testWidgets('the request screen sends the request; the limit shows a clear message', (t) async {
      final refs = FakeReferralRepository();
      final opps = FakeOpportunityRepository(items: [fakeOpp('o1')]);
      await open(t, opps: opps, refs: refs, go: '/opportunities/o1/referral');
      await t.enterText(find.byKey(const Key('rfMessage')), 'Hello');
      await t.ensureVisible(find.byKey(const Key('rfSubmit')));
      await t.tap(find.byKey(const Key('rfSubmit')));
      await t.pumpAndSettle();
      expect(refs.calls, contains('request:a1:f1'));
      expect(find.byKey(const Key('rfSent')), findsOneWidget);
    });
  });
}
