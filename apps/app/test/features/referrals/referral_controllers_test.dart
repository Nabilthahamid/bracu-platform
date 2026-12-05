import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/referrals/controllers/my_referrals_controller.dart';
import 'package:bracu_platform/features/referrals/controllers/placement_review_controller.dart';
import 'package:bracu_platform/features/referrals/controllers/referral_inbox_controller.dart';
import 'package:bracu_platform/features/referrals/controllers/referral_request_controller.dart';
import 'package:bracu_platform/features/referrals/models/placement.dart';
import 'package:bracu_platform/features/referrals/models/referral_states.dart';
import 'package:bracu_platform/features/referrals/models/referral_status.dart';
import 'package:bracu_platform/features/referrals/repositories/referral_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_referral_repository.dart';

class FakeOpener implements LinkOpener {
  final opened = <String>[];
  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return true;
  }
}

(ProviderContainer, FakeReferralRepository) make({FakeOpener? opener}) {
  final repo = FakeReferralRepository();
  final c = ProviderContainer(
    overrides: [
      referralRepositoryProvider.overrideWithValue(repo),
      if (opener != null) linkOpenerProvider.overrideWithValue(opener),
    ],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

void main() {
  group('move table (buttons)', () {
    test('who may move what, as built', () {
      expect(nextMoves(ReferralStatus.requested, asStudent: true), [
        ReferralStatus.withdrawn,
      ]);
      expect(nextMoves(ReferralStatus.requested, asStudent: false), [
        ReferralStatus.referred,
        ReferralStatus.declined,
      ]);
      expect(nextMoves(ReferralStatus.referred, asStudent: false), [
        ReferralStatus.interview,
        ReferralStatus.outcomeRejected,
      ]);
      expect(
        nextMoves(ReferralStatus.interview, asStudent: true),
        containsAll([ReferralStatus.withdrawn, ReferralStatus.outcomeOffer]),
      );
      for (final s in [
        ReferralStatus.declined,
        ReferralStatus.withdrawn,
        ReferralStatus.outcomeOffer,
        ReferralStatus.outcomeRejected,
      ]) {
        expect(nextMoves(s, asStudent: true), isEmpty);
        expect(nextMoves(s, asStudent: false), isEmpty);
      }
    });
  });

  group('ReferralRequestController', () {
    test('a single candidate and the newest file are preselected', () async {
      final (c, _) = make();
      final p = referralRequestControllerProvider('o1');
      await c.read(p.notifier).load();
      expect(c.read(p).candidateId, 'a1');
      expect(c.read(p).fileId, 'f1');
    });

    test('nothing chosen: issues, no call', () async {
      final (c, repo) = make();
      repo.candidateList = const [];
      repo.files = const [];
      final p = referralRequestControllerProvider('o1');
      await c.read(p.notifier).load();
      expect(await c.read(p.notifier).submit(), isFalse);
      expect(
        c.read(p).issues,
        containsAll([RequestIssue.candidateMissing, RequestIssue.resumeMissing]),
      );
      expect(repo.calls.where((x) => x.startsWith('request')), isEmpty);
    });

    test('a message over 500 characters is refused', () async {
      final (c, repo) = make();
      final p = referralRequestControllerProvider('o1');
      await c.read(p.notifier).load();
      c.read(p.notifier).setMessage('x' * 501);
      expect(await c.read(p.notifier).submit(), isFalse);
      expect(c.read(p).issues, contains(RequestIssue.messageLong));
      expect(repo.calls.where((x) => x.startsWith('request')), isEmpty);
    });

    test('submit sends the request', () async {
      final (c, repo) = make();
      final p = referralRequestControllerProvider('o1');
      await c.read(p.notifier).load();
      c.read(p.notifier).setMessage('Hello');
      expect(await c.read(p.notifier).submit(), isTrue);
      expect(repo.calls, contains('request:a1:f1'));
      expect(repo.lastMessage, 'Hello');
      expect(c.read(p).submitted, isTrue);
    });

    test('the request limit shows as LimitReached; a duplicate as Invalid', () async {
      final (c, repo) = make();
      final p = referralRequestControllerProvider('o1');
      await c.read(p.notifier).load();
      repo.failNextWith = const LimitReached();
      expect(await c.read(p.notifier).submit(), isFalse);
      expect(c.read(p).error, isA<LimitReached>());
      repo.failNextWith = const Invalid('duplicate');
      expect(await c.read(p.notifier).submit(), isFalse);
      expect((c.read(p).error as Invalid).reason, 'duplicate');
    });
  });

  group('MyReferralsController', () {
    test('withdraw calls the transition and refreshes', () async {
      final (c, repo) = make();
      repo.mine = [fakeReferral('r1')];
      final n = c.read(myReferralsControllerProvider.notifier);
      await n.load();
      expect(await n.withdraw('r1'), isTrue);
      expect(repo.calls, contains('transition:r1:withdrawn'));
      expect(
        c.read(myReferralsControllerProvider).items.single.status,
        ReferralStatus.withdrawn,
      );
    });

    test('a refused move is kept as Invalid(transition)', () async {
      final (c, repo) = make();
      repo.mine = [fakeReferral('r1', status: ReferralStatus.outcomeOffer)];
      final n = c.read(myReferralsControllerProvider.notifier);
      await n.load();
      repo.failNextWith = const Invalid('transition');
      expect(await n.withdraw('r1'), isFalse);
      expect(
        (c.read(myReferralsControllerProvider).error as Invalid).reason,
        'transition',
      );
    });
  });

  group('ReferralInboxController', () {
    test('move and the resume link', () async {
      final opener = FakeOpener();
      final (c, repo) = make(opener: opener);
      repo.inboxList = [fakeReferral('r1')];
      final n = c.read(referralInboxControllerProvider.notifier);
      await n.load();
      expect(await n.openResume('r1'), isTrue);
      expect(opener.opened.single, startsWith('https://signed.example/'));
      await n.move('r1', ReferralStatus.referred, note: 'sent');
      expect(repo.calls, contains('transition:r1:referred'));
      expect(repo.lastNote, 'sent');
    });

    test('a refused resume link is kept as an error', () async {
      final (c, repo) = make();
      repo.failNextWith = const NotFound();
      expect(
        await c.read(referralInboxControllerProvider.notifier).openResume('r1'),
        isFalse,
      );
      expect(c.read(referralInboxControllerProvider).error, isA<NotFound>());
    });
  });

  test('PlacementReviewController creates then verifies', () async {
    final (c, repo) = make();
    repo.placements = [
      const Placement(referralId: 'r1', studentName: 'Fake Student'),
    ];
    final n = c.read(placementReviewControllerProvider.notifier);
    await n.load();
    await n.create('r1');
    expect(repo.calls, contains('createPlacement:r1'));
    await n.verify('p1');
    expect(repo.calls, contains('verifyPlacement:p1'));
    expect(c.read(placementReviewControllerProvider).items, isEmpty);
  });
}
