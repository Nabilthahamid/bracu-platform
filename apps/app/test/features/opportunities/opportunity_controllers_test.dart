import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/core/share/share_service.dart';
import 'package:bracu_platform/features/opportunities/controllers/my_posts_controller.dart';
import 'package:bracu_platform/features/opportunities/controllers/opportunity_detail_controller.dart';
import 'package:bracu_platform/features/opportunities/controllers/opportunity_list_controller.dart';
import 'package:bracu_platform/features/opportunities/controllers/opportunity_moderation_controller.dart';
import 'package:bracu_platform/features/opportunities/controllers/opportunity_validators.dart';
import 'package:bracu_platform/features/opportunities/controllers/post_opportunity_controller.dart';
import 'package:bracu_platform/features/opportunities/controllers/posting_setting_controller.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_draft.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_error.dart';
import 'package:bracu_platform/features/opportunities/models/opportunity_states.dart';
import 'package:bracu_platform/features/opportunities/repositories/opportunity_repository.dart';
import 'package:bracu_platform/features/referrals/repositories/referral_repository.dart';
import 'package:bracu_platform/features/staff/controllers/staff_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_opportunity_repository.dart';
import '../../helpers/fake_referral_repository.dart';

class FakeOpener implements LinkOpener {
  final opened = <String>[];
  @override
  Future<bool> open(String url) async {
    opened.add(url);
    return true;
  }
}

class FakeShare implements ShareService {
  final shared = <String>[];
  @override
  Future<void> share({required String text, String? subject}) async =>
      shared.add(text);
}

(ProviderContainer, FakeOpportunityRepository) make({
  FakeReferralRepository? referrals,
  FakeOpener? opener,
  FakeShare? share,
  Set<String> roles = const {'student'},
}) {
  final repo = FakeOpportunityRepository(
    items: [
      fakeOpp('o1'),
      fakeOpp('o2', title: 'Marketing intern', type: OpportunityType.internship),
    ],
  );
  final c = ProviderContainer(
    overrides: [
      opportunityRepositoryProvider.overrideWithValue(repo),
      referralRepositoryProvider.overrideWithValue(
        referrals ?? FakeReferralRepository(),
      ),
      opportunityClockProvider.overrideWithValue(DateTime(2026, 12, 6)),
      myRolesProvider.overrideWith((ref) async => roles),
      if (opener != null) linkOpenerProvider.overrideWithValue(opener),
      if (share != null) shareServiceProvider.overrideWithValue(share),
    ],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

OpportunityDraft goodDraft() => const OpportunityDraft(
  title: 'Backend developer',
  organization: 'Fake Tech Ltd',
  description: 'We are hiring a backend developer for internal tools.',
  applyUrl: 'https://example.test/apply',
);

void main() {
  group('validators', () {
    test('links', () {
      expect(isAllowedOpportunityLink('https://example.test/a'), isTrue);
      for (final bad in [
        'http://example.test',
        'javascript:alert(1)',
        'data:text/html,x',
        'https://10.0.0.1/x',
        'https://bit.ly/x',
        'https://t.co/x',
        'https://u@example.test/',
        'https://localhost/x',
      ]) {
        expect(isAllowedOpportunityLink(bad), isFalse, reason: bad);
      }
    });

    test('a bad form shows every problem at once', () {
      final issues = validateDraft(
        const OpportunityDraft(
          title: 'abc',
          description: 'short',
          minCgpa: 5,
          applyUrl: 'http://x.test',
          applyEmail: 'bad',
        ),
        DateTime(2026, 12, 6),
      );
      expect(
        issues,
        containsAll([
          DraftIssue.titleShort,
          DraftIssue.organizationMissing,
          DraftIssue.descriptionShort,
          DraftIssue.cgpaRange,
          DraftIssue.linkInvalid,
          DraftIssue.emailInvalid,
        ]),
      );
    });

    test('a past deadline and a missing contact', () {
      final d = goodDraft().copyWith(
        deadlineAt: DateTime(2026, 1, 1),
        applyUrl: '',
      );
      final issues = validateDraft(d, DateTime(2026, 12, 6));
      expect(
        issues,
        containsAll([DraftIssue.deadlinePast, DraftIssue.contactMissing]),
      );
    });

    test('a good form has no issue', () {
      expect(validateDraft(goodDraft(), DateTime(2026, 12, 6)), isEmpty);
    });
  });

  group('error mapping', () {
    test('server keys become typed errors', () {
      expect(
        mapOpportunityError(
          const PostgrestException(message: 'limit_reached', code: '22023'),
        ),
        isA<LimitReached>(),
      );
      expect(
        mapOpportunityError(
          const PostgrestException(message: 'not_allowed', code: '42501'),
        ),
        isA<NotAllowed>(),
      );
      expect(
        mapOpportunityError(
          const PostgrestException(message: 'not_found', code: 'P0002'),
        ),
        isA<NotFound>(),
      );
      final e = mapOpportunityError(
        const PostgrestException(message: 'invalid_link', code: '22023'),
      );
      expect(e, isA<Invalid>());
      expect((e as Invalid).reason, 'link');
      expect(mapOpportunityError(Exception('SocketException: x')), isA<Network>());
    });
  });

  group('OpportunityListController', () {
    test('load fills the list and the Post button flag', () async {
      final (c, _) = make();
      await c.read(opportunityListControllerProvider.notifier).load();
      final s = c.read(opportunityListControllerProvider);
      expect(s.items.length, 2);
      expect(s.canPost, isTrue);
    });

    test('a type chip filters, and tapping it again clears it', () async {
      final (c, repo) = make();
      final n = c.read(opportunityListControllerProvider.notifier);
      await n.load();
      await n.setType(OpportunityType.internship);
      expect(c.read(opportunityListControllerProvider).items.single.id, 'o2');
      expect(repo.lastFilters?.type, OpportunityType.internship);
      await n.setType(OpportunityType.internship);
      expect(c.read(opportunityListControllerProvider).items.length, 2);
    });

    test('search, filters and sort reach the repository', () async {
      final (c, repo) = make();
      final n = c.read(opportunityListControllerProvider.notifier);
      await n.load();
      await n.setQuery('  market ');
      expect(repo.lastFilters?.query, 'market');
      await n.applyFilters(
        remote: true,
        location: 'Dhaka',
        hasReferral: true,
        deadlineSoon: true,
      );
      final f = repo.lastFilters!;
      expect(
        [f.remote, f.location, f.hasReferral, f.deadlineSoon],
        [true, 'Dhaka', true, true],
      );
      await n.setSort(OpportunitySort.deadline);
      expect(repo.lastFilters?.sort, OpportunitySort.deadline);
      await n.clearFilters();
      expect(repo.lastFilters?.hasReferral, isFalse);
    });

    test('pages of 20: a full page means there may be more', () async {
      final (c, repo) = make();
      repo.items = [for (var i = 0; i < 25; i++) fakeOpp('x$i')];
      final n = c.read(opportunityListControllerProvider.notifier);
      await n.load();
      expect(c.read(opportunityListControllerProvider).items.length, 20);
      expect(c.read(opportunityListControllerProvider).hasMore, isTrue);
      await n.loadMore();
      expect(repo.lastOffset, 20);
      expect(c.read(opportunityListControllerProvider).items.length, 25);
      expect(c.read(opportunityListControllerProvider).hasMore, isFalse);
    });

    test('an error is kept for the screen', () async {
      final (c, repo) = make();
      repo.failNextWith = const Network();
      await c.read(opportunityListControllerProvider.notifier).load();
      expect(c.read(opportunityListControllerProvider).error, isA<Network>());
    });
  });

  group('OpportunityDetailController', () {
    test('load gets the post, the fit and whether anyone can be asked', () async {
      final (c, _) = make();
      final p = opportunityDetailControllerProvider('o1');
      await c.read(p.notifier).load();
      final s = c.read(p);
      expect(s.opportunity?.id, 'o1');
      expect(s.fit?.score, 50);
      expect(s.hasCandidates, isTrue);
    });

    test('no candidates hides the referral button; no fit is not fatal', () async {
      final refs = FakeReferralRepository()..candidateList = const [];
      final (c, repo) = make(referrals: refs);
      repo.fitResult = null;
      final p = opportunityDetailControllerProvider('o1');
      await c.read(p.notifier).load();
      expect(c.read(p).hasCandidates, isFalse);
      expect(c.read(p).fit, isNull);
      expect(c.read(p).opportunity, isNotNull);
    });

    test('a hidden post is not found', () async {
      final (c, _) = make();
      final p = opportunityDetailControllerProvider('nope');
      await c.read(p.notifier).load();
      expect(c.read(p).error, isA<NotFound>());
    });

    test('apply opens the link, or the email app when there is no link', () async {
      final opener = FakeOpener();
      final (c, repo) = make(opener: opener);
      repo.items = [
        fakeOpp('o1'),
        fakeOpp('o3', url: null, email: 'hr@example.test'),
      ];
      await c.read(opportunityDetailControllerProvider('o1').notifier).load();
      await c.read(opportunityDetailControllerProvider('o1').notifier).openApply();
      await c.read(opportunityDetailControllerProvider('o3').notifier).load();
      await c.read(opportunityDetailControllerProvider('o3').notifier).openApply();
      expect(opener.opened, ['https://example.test/apply', 'mailto:hr@example.test']);
    });

    test('share sends the title and the deep link', () async {
      final share = FakeShare();
      final (c, _) = make(share: share);
      final p = opportunityDetailControllerProvider('o1');
      await c.read(p.notifier).load();
      await c.read(p.notifier).share('Backend developer');
      expect(share.shared.single, contains('/opportunities/o1'));
    });

    test('report reaches the repository and sets the notice', () async {
      final (c, repo) = make();
      final p = opportunityDetailControllerProvider('o1');
      await c.read(p.notifier).load();
      expect(await c.read(p.notifier).report('scam'), isTrue);
      expect(repo.calls, contains('report:o1:scam'));
      expect(c.read(p).notice, DetailNotice.reported);
    });
  });

  group('PostOpportunityController', () {
    test('an invalid form is refused and nothing is sent', () async {
      final (c, repo) = make();
      final n = c.read(postOpportunityControllerProvider.notifier);
      await n.start();
      n.setDraft(const OpportunityDraft(title: 'abc'));
      expect(await n.submit(), isFalse);
      expect(c.read(postOpportunityControllerProvider).issues, isNotEmpty);
      expect(repo.calls, isNot(contains('create')));
    });

    test('a good form is created and marked submitted', () async {
      final (c, repo) = make();
      final n = c.read(postOpportunityControllerProvider.notifier);
      await n.start();
      n.setDraft(goodDraft());
      expect(await n.submit(), isTrue);
      expect(repo.calls, contains('create'));
      expect(c.read(postOpportunityControllerProvider).submitted, isTrue);
    });

    test('editing calls update with the id', () async {
      final (c, repo) = make();
      final n = c.read(postOpportunityControllerProvider.notifier);
      await n.start(editing: fakeOpp('o9', mine: true));
      expect(
        c.read(postOpportunityControllerProvider).draft.title,
        'Backend developer',
      );
      expect(await n.submit(), isTrue);
      expect(repo.calls, contains('update:o9'));
    });

    test('the daily limit is kept as LimitReached', () async {
      final (c, repo) = make();
      final n = c.read(postOpportunityControllerProvider.notifier);
      await n.start();
      n.setDraft(goodDraft());
      repo.failNextWith = const LimitReached();
      expect(await n.submit(), isFalse);
      expect(c.read(postOpportunityControllerProvider).error, isA<LimitReached>());
    });

    test('posting can be closed to this role; preview needs a valid form', () async {
      final (c, repo) = make();
      repo.allowed = false;
      final n = c.read(postOpportunityControllerProvider.notifier);
      await n.start();
      expect(c.read(postOpportunityControllerProvider).canPost, isFalse);
      n.setDraft(goodDraft());
      n.showPreview();
      expect(c.read(postOpportunityControllerProvider).showPreview, isTrue);
    });
  });

  group('MyPostsController', () {
    test('status filter and close', () async {
      final (c, repo) = make();
      repo.mine = [
        fakeOpp('m1', mine: true, status: PostStatus.pending),
        fakeOpp('m2', mine: true, status: PostStatus.approved),
      ];
      final n = c.read(myPostsControllerProvider.notifier);
      await n.load();
      n.setFilter(PostStatus.pending);
      expect(n.visible.single.id, 'm1');
      await n.close('m2');
      expect(repo.calls, contains('close:m2'));
    });
  });

  group('OpportunityModerationController', () {
    test('reject without a reason is refused before any call', () async {
      final (c, repo) = make();
      final n = c.read(opportunityModerationControllerProvider.notifier);
      expect(await n.reject('q1', '  '), isFalse);
      expect(c.read(opportunityModerationControllerProvider).error, isA<Invalid>());
      expect(repo.calls.where((x) => x.startsWith('review')), isEmpty);
    });

    test('approve, reject and hold call the review function', () async {
      final (c, repo) = make();
      final n = c.read(opportunityModerationControllerProvider.notifier);
      await n.approve('a');
      await n.reject('b', 'Fake company');
      expect(repo.lastReason, 'Fake company');
      await n.hold('c');
      expect(
        repo.calls,
        containsAll(['review:a:approve', 'review:b:reject', 'review:c:hold']),
      );
    });

    test('a refusal from the server is kept', () async {
      final (c, repo) = make();
      repo.failNextWith = const NotAllowed();
      expect(
        await c.read(opportunityModerationControllerProvider.notifier).approve('a'),
        isFalse,
      );
      expect(c.read(opportunityModerationControllerProvider).error, isA<NotAllowed>());
    });
  });

  test('PostingSettingController loads and saves', () async {
    final (c, repo) = make();
    final n = c.read(postingSettingControllerProvider.notifier);
    await n.load();
    expect(c.read(postingSettingControllerProvider).value, 'verified_users');
    await n.save('staff_only');
    expect(repo.posting, 'staff_only');
    expect(c.read(postingSettingControllerProvider).saved, isTrue);
  });
}
