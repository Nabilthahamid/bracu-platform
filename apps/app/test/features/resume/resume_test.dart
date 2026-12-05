import 'package:bracu_platform/app.dart';
import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/features/auth/models/auth_models.dart';
import 'package:bracu_platform/features/auth/repositories/auth_repository.dart';
import 'package:bracu_platform/features/privacy/repositories/privacy_repository.dart';
import 'package:bracu_platform/features/profile/models/profile_models.dart';
import 'package:bracu_platform/features/profile/repositories/profile_repository.dart';
import 'package:bracu_platform/features/resume/controllers/resume_controller.dart';
import 'package:bracu_platform/features/resume/models/resume_models.dart';
import 'package:bracu_platform/features/resume/repositories/resume_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_file_picker.dart';
import '../../helpers/fake_privacy_repository.dart';
import '../../helpers/fake_profile_repository.dart';
import '../../helpers/fake_resume_repository.dart';

const _ready = ResumeSuggestion(
  id: 'sg1',
  status: ParseStatus.ready,
  headline: 'Software Engineer',
  linkedin: 'https://linkedin.com/in/fake-person',
  github: 'https://github.com/fakeperson',
  education: [
    SuggestedEducation(
      institution: 'BRAC University',
      degree: 'BSc',
      field: 'Computer Science',
      startYear: 2019,
      endYear: 2023,
      evidence: 'BRAC University',
    ),
  ],
  work: [
    SuggestedWork(
      title: 'Backend Intern',
      company: 'Fake Tech Ltd',
      description: 'Built small APIs.',
    ),
  ],
  skills: [SuggestedSkill(skillId: 's1', name: 'Python')],
  unmatchedSkills: ['Rust'],
);

class Rig {
  Rig({FakeFilePicker? picker})
    : picker = picker ?? FakeFilePicker(fakePdf()),
      resume = FakeResumeRepository(),
      profile = FakeProfileRepository();
  final FakeFilePicker picker;
  final FakeResumeRepository resume;
  final FakeProfileRepository profile;

  List<dynamic> get overrides => [
    filePickerServiceProvider.overrideWithValue(picker),
    resumeRepositoryProvider.overrideWithValue(resume),
    profileRepositoryProvider.overrideWithValue(profile),
    privacyRepositoryProvider.overrideWithValue(FakePrivacyRepository()),
    resumePollingProvider.overrideWithValue(
      const ResumePolling(interval: Duration.zero, maxAttempts: 3),
    ),
  ];
}

ProviderContainer container(Rig rig) {
  final c = ProviderContainer(overrides: rig.overrides.cast());
  addTearDown(c.dispose);
  c.listen(
    resumeControllerProvider,
    (_, _) {},
  ); // keep the autoDispose state alive
  return c;
}

void main() {
  group('models', () {
    test('a database row becomes a suggestion', () {
      final s = ResumeSuggestion.fromRow({
        'id': 'x',
        'parse_status': 'ready',
        'error_code': null,
        'suggested': {
          'headline': 'Dev',
          'links': {'linkedin': 'https://linkedin.com/in/a', 'github': null},
          'education': [
            {'institution': 'U', 'start_year': 2019, 'end_year': 2023},
          ],
          'work': [
            {'title': 'T', 'company': 'C', 'is_current': true},
          ],
          'skills': [
            {'skill_id': 's1', 'name': 'Python'},
            {'skill_id': '', 'name': 'bad'},
          ],
          'unmatched_skills': ['Rust', 5],
        },
      });
      expect(s.status, ParseStatus.ready);
      expect(s.headline, 'Dev');
      expect(s.github, isNull);
      expect(s.education.single.endYear, 2023);
      expect(s.work.single.isCurrent, isTrue);
      expect(s.skills.map((e) => e.skillId), ['s1']);
      expect(s.unmatchedSkills, ['Rust']);
      expect(s.isEmpty, isFalse);
    });

    test('a queued row with no result is empty', () {
      final s = ResumeSuggestion.fromRow({
        'id': 'x',
        'parse_status': 'queued',
        'suggested': null,
      });
      expect(s.status, ParseStatus.queued);
      expect(s.isEmpty, isTrue);
    });

    test('error codes map to failures', () {
      expect(failureFromCode('consent_missing'), ResumeFailure.consentMissing);
      expect(failureFromCode('no_text_found'), ResumeFailure.noTextFound);
      expect(failureFromCode('ocr_unavailable'), ResumeFailure.ocrUnavailable);
      expect(failureFromCode('whatever'), ResumeFailure.unknown);
      expect(failureFromCode(null), ResumeFailure.unknown);
    });

    test('database errors map to failures', () {
      expect(
        mapResumeError(
          const PostgrestException(message: 'ai_processing consent required'),
        ),
        ResumeFailure.consentMissing,
      );
      expect(
        mapResumeError(const PostgrestException(message: 'x', code: '53400')),
        ResumeFailure.dailyLimit,
      );
      expect(
        mapResumeError(const PostgrestException(message: 'x', code: '22023')),
        ResumeFailure.unsupportedType,
      );
      expect(mapResumeError(StateError('x')), ResumeFailure.unknown);
    });

    test('file types come from the extension', () {
      expect(mimeForExtension('a.PDF'), 'application/pdf');
      expect(mimeForExtension('a.jpeg'), 'image/jpeg');
      expect(mimeForExtension('a.exe'), isNull);
      expect(mimeForExtension('noext'), isNull);
    });
  });

  group('ResumeController', () {
    test('a cancelled dialog changes nothing', () async {
      final rig = Rig(picker: FakeFilePicker(null));
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(c.read(resumeControllerProvider).phase, ResumePhase.idle);
      expect(rig.resume.calls, isEmpty);
    });

    test('an unsupported file is refused before any upload', () async {
      final rig = Rig(picker: FakeFilePicker(fakePdf(name: 'virus.exe')));
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      final s = c.read(resumeControllerProvider);
      expect(s.failure, ResumeFailure.unsupportedType);
      expect(rig.resume.calls, isEmpty);
    });

    test('a file over 10 MB is refused before any upload', () async {
      final rig = Rig(
        picker: FakeFilePicker(fakePdf(size: maxResumeBytes + 1)),
      );
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(c.read(resumeControllerProvider).failure, ResumeFailure.tooLarge);
      expect(rig.resume.calls, isEmpty);
    });

    test('a failing file dialog is a failure, not a crash', () async {
      final rig = Rig()..picker.throwOnPick = true;
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(c.read(resumeControllerProvider).phase, ResumePhase.failed);
    });

    test('upload refused (no consent) is reported', () async {
      final rig = Rig();
      rig.resume.uploadFailsWith = ResumeFailure.consentMissing;
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      final s = c.read(resumeControllerProvider);
      expect(s.phase, ResumePhase.failed);
      expect(s.failure, ResumeFailure.consentMissing);
    });

    test(
      'it waits while queued, then shows the review with all ticked',
      () async {
        final rig = Rig();
        rig.resume.answers = [
          const ResumeSuggestion(id: 'sg1'),
          const ResumeSuggestion(id: 'sg1', status: ParseStatus.running),
          _ready,
        ];
        final c = container(rig);
        await c.read(resumeControllerProvider.notifier).pickAndUpload();
        final s = c.read(resumeControllerProvider);
        expect(s.phase, ResumePhase.review);
        expect(rig.resume.calls.where((e) => e == 'fetch'), hasLength(3));
        expect(s.selected, {
          'headline',
          'linkedin',
          'github',
          'edu:0',
          'work:0',
          'skill:s1',
        });
      },
    );

    test('a failed reading shows its reason', () async {
      final rig = Rig();
      rig.resume.answers = [
        const ResumeSuggestion(
          id: 'sg1',
          status: ParseStatus.failed,
          errorCode: 'no_text_found',
        ),
      ];
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(
        c.read(resumeControllerProvider).failure,
        ResumeFailure.noTextFound,
      );
    });

    test('it gives up after too many waits', () async {
      final rig = Rig();
      rig.resume.answers = [const ResumeSuggestion(id: 'sg1')];
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(c.read(resumeControllerProvider).failure, ResumeFailure.timeout);
    });

    test('a failed fetch is reported', () async {
      final rig = Rig();
      rig.resume.fetchFailsWith = ResumeFailure.network;
      final c = container(rig);
      await c.read(resumeControllerProvider.notifier).pickAndUpload();
      expect(c.read(resumeControllerProvider).failure, ResumeFailure.network);
    });

    test('toggle unticks and re-ticks', () async {
      final rig = Rig();
      rig.resume.answers = [_ready];
      final c = container(rig);
      final n = c.read(resumeControllerProvider.notifier);
      await n.pickAndUpload();
      n.toggle('edu:0');
      expect(
        c.read(resumeControllerProvider).selected,
        isNot(contains('edu:0')),
      );
      n.toggle('edu:0');
      expect(c.read(resumeControllerProvider).selected, contains('edu:0'));
    });

    test(
      'apply saves only the ticked items through the profile repository',
      () async {
        final rig = Rig();
        rig.resume.answers = [_ready];
        rig.profile.profile = const Profile(userId: 'u1', bio: 'keep me');
        final c = container(rig);
        final n = c.read(resumeControllerProvider.notifier);
        await n.pickAndUpload();
        n.toggle('github');
        n.toggle('work:0');
        await n.apply();

        final s = c.read(resumeControllerProvider);
        expect(s.phase, ResumePhase.done);
        expect(s.appliedCount, 4); // headline, linkedin, education, skill
        expect(rig.profile.lastSaved?.headline, 'Software Engineer');
        expect(
          rig.profile.lastSaved?.linkedinUrl,
          'https://linkedin.com/in/fake-person',
        );
        expect(rig.profile.lastSaved?.githubUrl, isNull);
        expect(rig.profile.lastSaved?.bio, 'keep me');
        expect(rig.profile.calls, contains('addEducation:BRAC University'));
        expect(rig.profile.calls, contains('addSkill:s1:3'));
        expect(rig.profile.calls.any((e) => e.startsWith('addWork')), isFalse);
        expect(rig.resume.calls.last, 'decide:true');
      },
    );

    test('applying nothing records a rejection and saves nothing', () async {
      final rig = Rig();
      rig.resume.answers = [_ready];
      final c = container(rig);
      final n = c.read(resumeControllerProvider.notifier);
      await n.pickAndUpload();
      for (final k in {...c.read(resumeControllerProvider).selected}) {
        n.toggle(k);
      }
      await n.apply();
      expect(c.read(resumeControllerProvider).appliedCount, 0);
      expect(rig.profile.calls, isEmpty);
      expect(rig.resume.calls.last, 'decide:false');
    });

    test('a non-https link from the server is never saved', () async {
      final rig = Rig();
      rig.resume.answers = [
        _ready.copyWith(linkedin: 'http://insecure.example'),
      ];
      final c = container(rig);
      final n = c.read(resumeControllerProvider.notifier);
      await n.pickAndUpload();
      await n.apply();
      expect(rig.profile.lastSaved?.linkedinUrl, isNull);
    });

    test('a refused save returns to the review with an error', () async {
      final rig = Rig();
      rig.resume.answers = [_ready];
      final c = container(rig);
      final n = c.read(resumeControllerProvider.notifier);
      await n.pickAndUpload();
      rig.profile.failNextWith = DataFailure.permissionDenied;
      await n.apply();
      final s = c.read(resumeControllerProvider);
      expect(s.phase, ResumePhase.review);
      expect(s.failure, isNotNull);
      expect(rig.resume.calls, isNot(contains('decide:true')));
    });

    test('discard rejects the suggestion and resets', () async {
      final rig = Rig();
      rig.resume.answers = [_ready];
      final c = container(rig);
      final n = c.read(resumeControllerProvider.notifier);
      await n.pickAndUpload();
      await n.discard();
      expect(c.read(resumeControllerProvider).phase, ResumePhase.idle);
      expect(rig.resume.calls.last, 'decide:false');
    });
  });

  group('ResumeView', () {
    Future<Rig> open(WidgetTester t, {Rig? rig}) async {
      t.view.physicalSize = const Size(900, 4000);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      final r = rig ?? Rig();
      r.resume.answers = [_ready];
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
            ...r.overrides.cast(),
          ],
          child: const App(),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('homeAuthButton')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('hubProfile')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('importResumeButton')));
      await t.pumpAndSettle();
      return r;
    }

    testWidgets('upload, review, untick one item, apply', (t) async {
      final rig = await open(t);
      await t.tap(find.byKey(const Key('resumePickButton')));
      await t.pumpAndSettle();

      expect(find.byKey(const Key('sugg-headline')), findsOneWidget);
      expect(find.text('BRAC University'), findsOneWidget);
      expect(
        find.textContaining('Rust'),
        findsOneWidget,
      ); // not in the catalogue
      expect(
        find.text('Found: BRAC University'),
        findsNothing,
      ); // shown inside subtitle
      await t.tap(find.byKey(const Key('sugg-work:0')));
      await t.pump();
      await t.tap(find.byKey(const Key('resumeApplyButton')));
      await t.pumpAndSettle();

      expect(find.byKey(const Key('resumeDone')), findsOneWidget);
      expect(find.text('Added 5 items to your profile.'), findsOneWidget);
      expect(rig.profile.calls.any((e) => e.startsWith('addWork')), isFalse);
      expect(rig.profile.calls, contains('addEducation:BRAC University'));
    });

    testWidgets('no consent shows the reason and a link to privacy', (t) async {
      final rig = Rig();
      rig.resume.uploadFailsWith = ResumeFailure.consentMissing;
      await open(t, rig: rig);
      await t.tap(find.byKey(const Key('resumePickButton')));
      await t.pumpAndSettle();
      expect(
        find.text('Turn on "AI processing" in your privacy settings first.'),
        findsOneWidget,
      );
      await t.tap(find.byKey(const Key('resumeOpenPrivacy')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('consent-ai_processing')), findsOneWidget);
    });

    testWidgets('a reading with nothing found says so', (t) async {
      final rig = Rig();
      await open(t, rig: rig);
      rig.resume.answers = [
        const ResumeSuggestion(id: 'sg1', status: ParseStatus.ready),
      ];
      await t.tap(find.byKey(const Key('resumePickButton')));
      await t.pumpAndSettle();
      expect(find.byKey(const Key('resumeNothing')), findsOneWidget);
    });
  });
}
