import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/core/links/link_opener.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/business/controllers/business_controllers.dart';
import 'package:bracu_platform/features/business/models/business_error.dart';
import 'package:bracu_platform/features/business/models/business_models.dart';
import 'package:bracu_platform/features/business/repositories/business_repository.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_business_repository.dart';
import '../../helpers/fake_staff_repository.dart';

class FakePicker implements FilePickerService {
  FakePicker(this.file);
  PickedFile? file;
  @override
  Future<PickedFile?> pickDocument({List<String>? extensions}) async => file;
}

(ProviderContainer, FakeBusinessRepository) make({FilePickerService? picker}) {
  final log = <String>[];
  final repo = FakeBusinessRepository(log: log)
    ..items = [fakeListing('b1'), fakeListing('b2', name: 'Poster Studio')];
  final c = ProviderContainer(
    overrides: [
      businessRepositoryProvider.overrideWithValue(repo),
      linkOpenerProvider.overrideWithValue(FakeLinkOpener(log)),
      if (picker != null) filePickerServiceProvider.overrideWithValue(picker),
    ],
  );
  addTearDown(c.dispose);
  return (c, repo);
}

BusinessDraft goodDraft() => const BusinessDraft(
  categoryId: 'c1',
  name: 'Fake Shop',
  shortDescription: 'Home-cooked lunch boxes near campus.',
  linkUrl: 'https://example.test/shop',
);

void main() {
  group('link rules in the form (the server checks again)', () {
    final good = [
      'https://example.test/shop',
      '  HTTPS://Example.TEST/Path  ',
      'https://www.facebook.com/fakeshop',
      'https://instagram.com/fakeshop',
      'https://www.linkedin.com/company/fake',
      'https://www.tiktok.com/@fake',
      'https://youtube.com/@fake',
      'https://my-shop.com.bd',
    ];
    final bad = {
      'http://example.test': 'http',
      'javascript:alert(1)': 'javascript:',
      'data:text/html,hi': 'data:',
      'https://192.168.1.10/shop': 'IP address',
      'https://user:pass@example.test': 'user:pass@',
      'https://bit.ly/abc': 'bit.ly',
      'https://tinyurl.com/abc': 'tinyurl.com',
      'https://t.co/abc': 't.co',
      'https://goo.gl/abc': 'goo.gl',
      'https://cutt.ly/abc': 'cutt.ly',
      'https://is.gd/abc': 'is.gd',
      'https://localhost/shop': 'no dot in the host',
      '': 'empty',
    };
    for (final u in good) {
      test('allowed: $u', () => expect(businessLinkLooksValid(u), isTrue));
    }
    bad.forEach((u, why) {
      test(
        'refused ($why): $u',
        () => expect(businessLinkLooksValid(u), isFalse),
      );
    });
    test('refused: over 500 characters', () {
      expect(
        businessLinkLooksValid('https://example.test/${'a' * 500}'),
        isFalse,
      );
    });
  });

  group('CategoryListController', () {
    test('shows only active categories', () async {
      final (c, _) = make();
      await c.read(categoryListControllerProvider.notifier).load();
      expect(
        c.read(categoryListControllerProvider).categories.map((x) => x.id),
        ['c1', 'c2'],
      );
    });
  });

  group('BusinessListController', () {
    test('home shows everything; a category scope filters', () async {
      final (c, repo) = make();
      repo.items = [
        fakeListing('b1'),
        fakeListing('b2', name: 'Poster Studio').copyWith(categoryId: 'c2'),
      ];
      await c.read(businessListControllerProvider('home').notifier).load();
      expect(
        c.read(businessListControllerProvider('home')).items,
        hasLength(2),
      );
      await c.read(businessListControllerProvider('c2').notifier).load();
      expect(
        c.read(businessListControllerProvider('c2')).items.single.id,
        'b2',
      );
      expect(
        repo.calls,
        contains(
          'search:c2::'
          ':0',
        ),
      );
    });

    test('search text and city go to the server, from page 0', () async {
      final (c, repo) = make();
      final n = c.read(businessListControllerProvider('all').notifier);
      await n.setQuery('poster');
      await n.setCity('Dhaka');
      expect(repo.calls.last, 'search:-:poster:Dhaka:0');
      expect(
        c.read(businessListControllerProvider('all')).items.single.name,
        'Poster Studio',
      );
    });

    test('a full page enables paging', () async {
      final (c, repo) = make();
      repo.items = [for (var i = 0; i < 20; i++) fakeListing('x$i')];
      final n = c.read(businessListControllerProvider('all').notifier);
      await n.load();
      expect(c.read(businessListControllerProvider('all')).hasMore, isTrue);
      await n.loadMore();
      expect(repo.searchPages, 1);
      expect(
        c.read(businessListControllerProvider('all')).items,
        hasLength(40),
      );
    });

    test('an error is kept, not thrown', () async {
      final (c, repo) = make();
      repo.failNextWith = const BusinessNetwork();
      await c.read(businessListControllerProvider('all').notifier).load();
      expect(
        c.read(businessListControllerProvider('all')).error,
        isA<BusinessNetwork>(),
      );
    });
  });

  group('PostBusinessController', () {
    test('an invalid link is refused with no call', () async {
      final (c, repo) = make();
      final n = c.read(postBusinessControllerProvider.notifier);
      await n.load();
      n.edit((_) => goodDraft().copyWith(linkUrl: 'http://example.test'));
      expect(await n.submit(), isFalse);
      expect(c.read(postBusinessControllerProvider).issues, [
        BusinessIssue.link,
      ]);
      expect(repo.calls.where((x) => x == 'create'), isEmpty);
    });

    test('nothing filled in lists the issues', () async {
      final (c, _) = make();
      final n = c.read(postBusinessControllerProvider.notifier);
      await n.load();
      expect(await n.submit(), isFalse);
      expect(
        c.read(postBusinessControllerProvider).issues,
        containsAll([
          BusinessIssue.category,
          BusinessIssue.name,
          BusinessIssue.shortDescription,
          BusinessIssue.link,
        ]),
      );
    });

    test('show contact needs an email or a phone', () {
      expect(
        PostBusinessController.check(goodDraft().copyWith(showContact: true)),
        [BusinessIssue.contact],
      );
      expect(
        PostBusinessController.check(
          goodDraft().copyWith(
            showContact: true,
            contactPhone: '+8801700000000',
          ),
        ),
        isEmpty,
      );
    });

    test(
      'a good form is sent; the limit and a server link error are kept',
      () async {
        final (c, repo) = make();
        final n = c.read(postBusinessControllerProvider.notifier);
        await n.load();
        n.edit((_) => goodDraft());
        repo.failNextWith = const BusinessLimitReached();
        expect(await n.submit(), isFalse);
        expect(
          c.read(postBusinessControllerProvider).error,
          isA<BusinessLimitReached>(),
        );
        repo.failNextWith = const BusinessInvalid('link');
        expect(await n.submit(), isFalse);
        expect(
          (c.read(postBusinessControllerProvider).error as BusinessInvalid)
              .field,
          'link',
        );
        expect(await n.submit(), isTrue);
        expect(c.read(postBusinessControllerProvider).submitted, isTrue);
        expect(repo.lastDraft!.name, 'Fake Shop');
      },
    );

    test('editing calls update', () async {
      final (c, repo) = make();
      final n = c.read(postBusinessControllerProvider.notifier);
      await n.load(editing: fakeListing('b1', mine: true));
      expect(await n.submit(), isTrue);
      expect(repo.calls, contains('update:b1'));
    });

    test('a logo: a big file is refused, a good one is uploaded', () async {
      final big = PickedFile(
        name: 'big.png',
        bytes: Uint8List(maxLogoBytes + 1),
        mime: 'image/png',
      );
      final (c, repo) = make(picker: FakePicker(big));
      final n = c.read(postBusinessControllerProvider.notifier);
      await n.load();
      await n.pickLogo();
      expect(
        (c.read(postBusinessControllerProvider).error as BusinessInvalid).field,
        'logo',
      );
      expect(repo.calls.where((x) => x.startsWith('upload')), isEmpty);

      final ok = PickedFile(
        name: 'logo.png',
        bytes: Uint8List(100),
        mime: 'image/png',
      );
      final (c2, repo2) = make(picker: FakePicker(ok));
      final n2 = c2.read(postBusinessControllerProvider.notifier);
      await n2.load();
      await n2.pickLogo();
      expect(c2.read(postBusinessControllerProvider).draft.logoFileId, 'f1');
      expect(repo2.calls, contains('upload:logo.png'));
      n2.removeLogo();
      expect(c2.read(postBusinessControllerProvider).draft.logoFileId, isNull);
    });
  });

  group('OpenBusinessController (leaving the app)', () {
    test('without the notice confirmed nothing happens', () async {
      final (c, repo) = make();
      final n = c.read(openBusinessControllerProvider.notifier);
      expect(n.needsNotice, isTrue);
      expect(await n.openBusiness(fakeListing('b1')), isFalse);
      expect(repo.calls, isEmpty);
    });

    test('confirmed: the click is recorded, then the link opens', () async {
      final (c, repo) = make();
      final n = c.read(openBusinessControllerProvider.notifier);
      expect(await n.openBusiness(fakeListing('b1'), confirmed: true), isTrue);
      expect(repo.calls, ['click:b1', 'open:https://example.test/shop']);
      expect(n.needsNotice, isFalse);
    });

    test(
      'after the first time in a session it opens without the notice',
      () async {
        final (c, repo) = make();
        final n = c.read(openBusinessControllerProvider.notifier);
        await n.openBusiness(fakeListing('b1'), confirmed: true);
        repo.calls.clear();
        expect(await n.openBusiness(fakeListing('b2')), isTrue);
        expect(repo.calls, ['click:b2', 'open:https://example.test/shop']);
      },
    );

    test('a failed click count does not stop the visitor', () async {
      final (c, repo) = make();
      repo.failClick = true;
      final n = c.read(openBusinessControllerProvider.notifier);
      expect(await n.openBusiness(fakeListing('b1'), confirmed: true), isTrue);
      expect(repo.calls.last, startsWith('open:'));
    });
  });

  group('MyBusinessesController', () {
    test('hide and delete refresh the list', () async {
      final (c, repo) = make();
      repo.mine = [
        fakeListing('m1', mine: true),
        fakeListing('m2', mine: true),
      ];
      final n = c.read(myBusinessesControllerProvider.notifier);
      await n.load();
      expect(await n.setHidden('m1', true), isTrue);
      expect(
        c.read(myBusinessesControllerProvider).items.first.isHidden,
        isTrue,
      );
      expect(await n.delete('m2'), isTrue);
      expect(c.read(myBusinessesControllerProvider).items, hasLength(1));
    });

    test('a refused move keeps the error', () async {
      final (c, repo) = make();
      repo.mine = [fakeListing('m1', mine: true)];
      final n = c.read(myBusinessesControllerProvider.notifier);
      await n.load();
      repo.failNextWith = const BusinessNotFound();
      expect(await n.delete('m1'), isFalse);
      expect(
        c.read(myBusinessesControllerProvider).error,
        isA<BusinessNotFound>(),
      );
    });
  });

  group('ReportBusinessController', () {
    test('sends a report; a second one shows the duplicate error', () async {
      final (c, repo) = make();
      final n = c.read(reportBusinessControllerProvider.notifier);
      const r = BusinessReport(
        listingId: 'b1',
        reason: BusinessReportReason.scam,
      );
      expect(await n.send(r), isTrue);
      expect(c.read(reportBusinessControllerProvider).sent, isTrue);
      expect(repo.calls, ['report:b1:scam']);
      repo.failNextWith = const BusinessInvalid('duplicate');
      expect(await n.send(r), isFalse);
      expect(
        (c.read(reportBusinessControllerProvider).error as BusinessInvalid)
            .field,
        'duplicate',
      );
    });
  });

  group('BusinessModerationController (staff)', () {
    BusinessQueueItem item(String id, {bool flagged = false}) =>
        BusinessQueueItem(
          id: id,
          name: 'Shop $id',
          shortDescription: 'Lunch boxes',
          linkUrl: 'https://example.test/$id',
          linkHost: 'example.test',
          status: flagged ? BusinessStatus.flagged : BusinessStatus.pending,
        );

    test('reject needs a reason and makes no call without one', () async {
      final (c, repo) = make();
      repo.queueItems = [item('q1')];
      final n = c.read(businessModerationControllerProvider.notifier);
      await n.load();
      expect(await n.review('q1', 'reject', reason: ' '), isFalse);
      expect(repo.calls.where((x) => x.startsWith('review')), isEmpty);
      expect(
        await n.review('q1', 'reject', reason: 'Not a real business'),
        isTrue,
      );
      expect(repo.calls, contains('review:q1:reject:Not a real business'));
      expect(c.read(businessModerationControllerProvider).items, isEmpty);
    });

    test(
      'hold leaves it in the queue; check link opens outside the app',
      () async {
        final (c, repo) = make();
        repo.queueItems = [item('q1', flagged: true)];
        final n = c.read(businessModerationControllerProvider.notifier);
        await n.load();
        await n.review('q1', 'hold');
        expect(
          c.read(businessModerationControllerProvider).items,
          hasLength(1),
        );
        expect(await n.checkLink(repo.queueItems.single), isTrue);
        expect(repo.calls.last, 'open:https://example.test/q1');
      },
    );

    test('a server refusal is kept (a student calling it)', () async {
      final (c, repo) = make();
      repo.failNextWith = const BusinessNotAllowed();
      await c.read(businessModerationControllerProvider.notifier).load();
      expect(
        c.read(businessModerationControllerProvider).error,
        isA<BusinessNotAllowed>(),
      );
      expect(repo.calls, ['queue']);
    });
  });

  group('CategoryAdminController (staff)', () {
    test('create, disable, enable', () async {
      final (c, repo) = make();
      final n = c.read(categoryAdminControllerProvider.notifier);
      await n.load();
      expect(await n.create(' Pets '), isTrue);
      expect(repo.calls, contains('cat:create::Pets:'));
      await n.setActive('c1', false);
      expect(
        c
            .read(categoryAdminControllerProvider)
            .categories
            .firstWhere((x) => x.id == 'c1')
            .isActive,
        isFalse,
      );
    });

    test(
      'move swaps two sort values; a delete in use shows the error',
      () async {
        final (c, repo) = make();
        final n = c.read(categoryAdminControllerProvider.notifier);
        await n.load();
        expect(await n.move('c2', -1), isTrue);
        expect(
          repo.calls,
          containsAll(['cat:reorder:c2::1', 'cat:reorder:c1::2']),
        );
        repo.failNextWith = const BusinessInvalid('in_use');
        expect(await n.delete('c1'), isFalse);
        expect(
          (c.read(categoryAdminControllerProvider).error as BusinessInvalid)
              .field,
          'in_use',
        );
      },
    );

    test('the first category cannot move up', () async {
      final (c, repo) = make();
      final n = c.read(categoryAdminControllerProvider.notifier);
      await n.load();
      expect(await n.move('c1', -1), isFalse);
      expect(repo.calls.where((x) => x.startsWith('cat:')), isEmpty);
    });
  });

  group('screens', () {
    Future<FakeBusinessRepository> open(
      WidgetTester t,
      String go, {
      Set<String> roles = const {'student'},
      FakeBusinessRepository? repo,
    }) async {
      t.view.physicalSize = const Size(900, 3000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final log = <String>[];
      final r = repo ?? FakeBusinessRepository(log: log);
      if (repo == null) {
        r.items = [
          fakeListing('b1'),
          fakeListing(
            'b2',
            name: 'Web Studio',
            role: 'alumnus',
            email: 'hello@example.test',
          ),
        ];
      }
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(
              FakeAuthRepository(
                user: const SessionUser(
                  id: 'u1',
                  email: 'a@g.bracu.ac.bd',
                  emailConfirmed: true,
                ),
              ),
            ),
            staffRepositoryProvider.overrideWithValue(
              FakeStaffRepository(roles: roles),
            ),
            businessRepositoryProvider.overrideWithValue(r),
            linkOpenerProvider.overrideWithValue(FakeLinkOpener(r.log)),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      GoRouter.of(t.element(find.byType(Scaffold).first)).go(go);
      await t.pumpAndSettle();
      return r;
    }

    testWidgets(
      'home shows the categories and cards with the not-verified line',
      (t) async {
        await open(t, '/business');
        expect(find.byKey(const Key('bizCat-c1')), findsOneWidget);
        expect(find.byKey(const Key('bizCat-c2')), findsOneWidget);
        expect(find.byKey(const Key('bizCat-c3')), findsNothing); // disabled
        expect(find.byKey(const Key('bizCard-b1')), findsOneWidget);
        expect(find.byKey(const Key('bizNotVerified-b1')), findsOneWidget);
        expect(
          find.text('Listed by a member, not verified by OCSAR'),
          findsWidgets,
        );
        expect(find.byKey(const Key('bizMember-b2')), findsOneWidget);
        // no price, no buy button, no cart
        expect(find.textContaining('Buy'), findsNothing);
        expect(find.textContaining('Price'), findsNothing);
      },
    );

    testWidgets('the leaving-the-app notice appears before the link opens', (
      t,
    ) async {
      final repo = await open(t, '/business');
      await t.tap(find.byKey(const Key('bizCard-b1')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizLeaveSheet')), findsOneWidget);
      expect(
        find.text('OCSAR does not check or guarantee this business.'),
        findsOneWidget,
      );
      expect(find.text('Website: example.test'), findsOneWidget);
      expect(repo.calls.where((x) => x.startsWith('open')), isEmpty);
      expect(repo.calls.where((x) => x.startsWith('click')), isEmpty);
      // Cancel: nothing opens, nothing is counted.
      await t.tap(find.byKey(const Key('bizLeaveCancel')));
      await t.pumpAndSettle();
      expect(repo.calls.where((x) => x.startsWith('open')), isEmpty);
      // Open: the click is counted, then the link opens.
      await t.tap(find.byKey(const Key('bizCard-b1')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('bizLeaveOpen')));
      await t.pumpAndSettle();
      expect(
        repo.calls.where((x) => x.startsWith('click') || x.startsWith('open')),
        ['click:b1', 'open:https://example.test/shop'],
      );
      // The second tap in the same session opens straight away.
      await t.tap(find.byKey(const Key('bizCard-b1')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizLeaveSheet')), findsNothing);
      expect(repo.calls.where((x) => x.startsWith('open')), hasLength(2));
    });

    testWidgets('the details sheet hides contact that was not given', (
      t,
    ) async {
      await open(t, '/business');
      await t.tap(find.byKey(const Key('bizDetailsBtn-b1')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizDetail')), findsOneWidget);
      expect(find.byKey(const Key('bizContactEmail')), findsNothing);
      expect(find.byKey(const Key('bizContactPhone')), findsNothing);
      expect(find.byKey(const Key('bizDetailNotVerified')), findsOneWidget);
      expect(find.byKey(const Key('bizShare')), findsOneWidget);
      expect(find.byKey(const Key('bizReport')), findsOneWidget);
    });

    testWidgets('the details sheet shows contact when the owner gave it', (
      t,
    ) async {
      await open(t, '/business');
      await t.tap(find.byKey(const Key('bizDetailsBtn-b2')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizContactEmail')), findsOneWidget);
      expect(find.text('hello@example.test'), findsOneWidget);
    });

    testWidgets('reporting sends the reason', (t) async {
      final repo = await open(t, '/business');
      await t.tap(find.byKey(const Key('bizDetailsBtn-b1')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('bizReport')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('bizReason-wrong_link')));
      await t.tap(find.byKey(const Key('bizReportSend')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('report:b1:wrong_link'));
      expect(find.byKey(const Key('bizReportSent')), findsOneWidget);
    });

    testWidgets('a category screen filters and searches', (t) async {
      final repo = FakeBusinessRepository();
      repo.items = [
        fakeListing('b1'),
        fakeListing('b2', name: 'Poster Studio').copyWith(categoryId: 'c2'),
      ];
      await open(t, '/business/category/c2', repo: repo);
      expect(find.byKey(const Key('bizCard-b2')), findsOneWidget);
      expect(find.byKey(const Key('bizCard-b1')), findsNothing);
      await t.enterText(find.byKey(const Key('bizSearch')), 'zzz');
      await t.testTextInput.receiveAction(TextInputAction.done);
      await t.pumpAndSettle(const Duration(seconds: 1));
      expect(find.byKey(const Key('bizEmpty')), findsOneWidget);
    });

    testWidgets('the form shows issues and makes no call for a bad link', (
      t,
    ) async {
      final repo = await open(t, '/business/new');
      await t.enterText(find.byKey(const Key('bizFieldName')), 'Fake Shop');
      await t.enterText(
        find.byKey(const Key('bizFieldShort')),
        'Home-cooked lunch boxes near campus.',
      );
      await t.enterText(
        find.byKey(const Key('bizFieldLink')),
        'http://bit.ly/x',
      );
      await t.ensureVisible(find.byKey(const Key('bizSubmit')));
      await t.tap(find.byKey(const Key('bizSubmit')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizIssue-link')), findsOneWidget);
      expect(find.byKey(const Key('bizIssue-category')), findsOneWidget);
      expect(repo.calls.where((x) => x == 'create'), isEmpty);
      expect(find.byKey(const Key('bizReviewNote')), findsOneWidget);
      expect(
        find.text('Staff review your listing before it appears.'),
        findsOneWidget,
      );
    });

    testWidgets(
      'the form sends a good listing, and the limit shows a clear message',
      (t) async {
        final repo = FakeBusinessRepository();
        await open(t, '/business/new', repo: repo);
        await t.enterText(find.byKey(const Key('bizFieldName')), 'Fake Shop');
        await t.enterText(
          find.byKey(const Key('bizFieldShort')),
          'Home-cooked lunch boxes near campus.',
        );
        await t.enterText(
          find.byKey(const Key('bizFieldLink')),
          'https://example.test/shop',
        );
        await t.ensureVisible(find.byKey(const Key('bizFieldCategory')));
        await t.tap(find.byKey(const Key('bizFieldCategory')));
        await t.pumpAndSettle();
        await t.tap(find.text('Food and Catering').last);
        await t.pumpAndSettle();
        repo.failNextWith = const BusinessLimitReached();
        await t.ensureVisible(find.byKey(const Key('bizSubmit')));
        await t.tap(find.byKey(const Key('bizSubmit')));
        await t.pumpAndSettle();
        expect(
          find.text('You reached a limit: 3 listings, and 5 new ones a day.'),
          findsOneWidget,
        );
        await t.tap(find.byKey(const Key('bizSubmit')));
        await t.pumpAndSettle();
        expect(repo.calls, contains('create'));
      },
    );

    testWidgets(
      'my businesses shows status, the reject reason and the actions',
      (t) async {
        final repo = FakeBusinessRepository()
          ..mine = [
            fakeListing(
              'm1',
              mine: true,
              status: BusinessStatus.rejected,
              rejectReason: 'Link is not a business',
            ),
            fakeListing('m2', mine: true, hidden: true),
          ];
        await open(t, '/business/mine', repo: repo);
        expect(find.byKey(const Key('bizStatus-m1')), findsOneWidget);
        expect(find.text('Reason: Link is not a business'), findsOneWidget);
        expect(find.byKey(const Key('bizHidden-m2')), findsOneWidget);
        await t.tap(find.byKey(const Key('bizHideBtn-m2')));
        await t.pumpAndSettle();
        expect(repo.calls, contains('hide:m2:false'));
        await t.tap(find.byKey(const Key('bizDeleteBtn-m1')));
        await t.pumpAndSettle();
        await t.tap(find.byKey(const Key('bizDeleteConfirm')));
        await t.pumpAndSettle();
        expect(repo.calls, contains('delete:m1'));
      },
    );

    testWidgets(
      'a student cannot reach the staff screens and no staff call is made',
      (t) async {
        final repo = await open(t, '/staff/business');
        expect(find.byKey(const Key('staffOnly')), findsOneWidget);
        expect(repo.calls.where((x) => x == 'queue'), isEmpty);
        GoRouter.of(t.element(find.byType(Scaffold).first))
            .go('/staff/business/categories');
        await t.pumpAndSettle();
        expect(find.byKey(const Key('staffOnly')), findsOneWidget);
        expect(repo.calls.where((x) => x.startsWith('cat:')), isEmpty);
      },
    );

    testWidgets('staff see the queue, the host, and approve or reject', (
      t,
    ) async {
      final repo = FakeBusinessRepository()
        ..queueItems = const [
          BusinessQueueItem(
            id: 'q1',
            name: 'Reported Shop',
            shortDescription: 'Lunch boxes',
            linkUrl: 'https://example.test/q1',
            linkHost: 'example.test',
            status: BusinessStatus.flagged,
            reportCount: 3,
            reasons: ['scam', 'wrong_link'],
            ownerName: 'Fake Owner',
          ),
          BusinessQueueItem(
            id: 'q2',
            name: 'New Shop',
            shortDescription: 'Posters',
            linkUrl: 'https://example.test/q2',
            linkHost: 'example.test',
          ),
        ];
      await open(
        t,
        '/staff/business',
        roles: const {'ocsar_staff'},
        repo: repo,
      );
      expect(find.byKey(const Key('bizHost-q1')), findsOneWidget);
      expect(find.byKey(const Key('bizFlagged-q1')), findsOneWidget);
      expect(find.byKey(const Key('bizReports-q1')), findsOneWidget);
      await t.tap(find.byKey(const Key('bizCheck-q1')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('open:https://example.test/q1'));
      await t.tap(find.byKey(const Key('bizApprove-q2')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('review:q2:approve:'));
      await t.tap(find.byKey(const Key('bizRejectBtn-q1')));
      await t.pumpAndSettle();
      await t.enterText(
        find.byKey(const Key('bizRejectReason')),
        'The page is not a business',
      );
      await t.tap(find.byKey(const Key('bizRejectConfirm')));
      await t.pumpAndSettle();
      expect(
        repo.calls,
        contains('review:q1:reject:The page is not a business'),
      );
    });

    testWidgets('staff manage categories', (t) async {
      final repo = await open(
        t,
        '/staff/business/categories',
        roles: const {'admin'},
      );
      expect(find.byKey(const Key('bizCatRow-c1')), findsOneWidget);
      await t.enterText(find.byKey(const Key('bizCatNew')), 'Pets');
      await t.tap(find.byKey(const Key('bizCatAddBtn')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('cat:create::Pets:'));
      await t.tap(find.byKey(const Key('bizCatActive-c1')));
      await t.pumpAndSettle();
      expect(repo.calls, contains('cat:disable:c1::'));
    });

    testWidgets('a shared link opens the listing; a missing one says so', (
      t,
    ) async {
      await open(t, '/business/b1');
      expect(find.byKey(const Key('bizDetail')), findsOneWidget);
      GoRouter.of(t.element(find.byType(Scaffold).first))
          .go('/business/missing');
      await t.pumpAndSettle();
      expect(find.byKey(const Key('bizError')), findsOneWidget);
    });
  });
}
