import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/controllers/auth_controller.dart';
import '../../features/auth/views/account_view.dart';
import '../../features/auth/views/reset_password_view.dart';
import '../../features/auth/views/sign_in_view.dart';
import '../../features/forum/views/ask_question_screen.dart';
import '../../features/opportunities/models/opportunity.dart';
import '../../features/opportunities/views/my_posts_screen.dart';
import '../../features/opportunities/views/opportunity_detail_screen.dart';
import '../../features/opportunities/views/opportunity_list_screen.dart';
import '../../features/opportunities/views/opportunity_moderation_screen.dart';
import '../../features/opportunities/views/post_opportunity_screen.dart';
import '../../features/opportunities/views/posting_setting_screen.dart';
import '../../features/referrals/views/my_referrals_screen.dart';
import '../../features/referrals/views/placement_review_screen.dart';
import '../../features/referrals/views/referral_inbox_screen.dart';
import '../../features/referrals/views/referral_request_screen.dart';
import '../../features/forum/views/forum_home_screen.dart';
import '../../features/forum/views/moderation_queue_screen.dart';
import '../../features/forum/views/question_detail_screen.dart';
import '../../features/ask_router/views/ask_inbox_screen.dart';
import '../../features/home/views/home_view.dart';
import '../../features/privacy/views/privacy_view.dart';
import '../../features/profile/views/contact_edit_screen.dart';
import '../../features/profile/views/cv_upload_screen.dart';
import '../../features/profile/views/education_edit_screen.dart';
import '../../features/profile/views/employment_edit_screen.dart';
import '../../features/profile/views/languages_edit_screen.dart';
import '../../features/profile/views/member_profile_screen.dart';
import '../../features/profile/views/objective_edit_screen.dart';
import '../../features/profile/views/personal_edit_screen.dart';
import '../../features/profile/views/profile_screen.dart';
import '../../features/profile/views/projects_edit_screen.dart';
import '../../features/profile/views/references_edit_screen.dart';
import '../../features/profile/views/skills_edit_screen.dart';
import '../../features/profile/views/training_edit_screen.dart';
import '../../features/resume/views/resume_view.dart';
import '../../features/staff/views/staff_queue_view.dart';
import '../../features/verification/views/verify_view.dart';
import '../../features/notifications/views/notifications_screen.dart';
import '../../features/offers/views/offers_screen.dart';
import '../../features/opportunities/views/scam_keywords_screen.dart';
import '../../features/events/views/announcements_screen.dart';
import '../../features/events/views/event_form_screen.dart';
import '../../features/events/views/events_screen.dart';
import '../../features/events/views/impact_screen.dart';
import '../../features/meetings/views/meeting_request_screen.dart';
import '../../features/meetings/views/meetings_screen.dart';
import '../../features/mentors/views/mentors_screen.dart';
import '../../features/business/models/business_models.dart';
import '../../features/business/views/business_category_screen.dart';
import '../../features/business/views/business_detail.dart';
import '../../features/business/views/business_home_screen.dart';
import '../../features/business/views/business_moderation_screen.dart';
import '../../features/business/views/category_admin_screen.dart';
import '../../features/business/views/my_businesses_screen.dart';
import '../../features/business/views/post_business_screen.dart';
import '../../features/classroom/views/announcement_compose_screen.dart';
import '../../features/classroom/views/class_home_screen.dart';
import '../../features/classroom/views/create_class_screen.dart';
import '../../features/classroom/views/join_class_screen.dart';
import '../../features/classroom/views/material_add_screen.dart';
import '../../features/classroom/views/my_classes_screen.dart';
import '../../features/classroom/views/request_teacher_screen.dart';
import '../../features/classroom/views/teacher_approval_queue_screen.dart';
import '../../features/classroom/models/assignment_models.dart';
import '../../features/classroom/views/assignment_detail_screen.dart';
import '../../features/classroom/views/assignment_editor_screen.dart';
import '../../features/classroom/views/exams_tab.dart';
import '../../features/classroom/views/attendance_screen.dart';
import '../../features/classroom/views/gradebook_screen.dart';
import '../../features/classroom/views/progress_screen.dart';
import '../../features/classroom/views/staff_counts_screen.dart';
import '../../features/classroom/views/grading_screen.dart';
import '../../features/classroom/views/score_entry_screen.dart';
import '../../features/classroom/views/upcoming_screen.dart';
import '../../features/classroom/views/ai_quiz_draft_screen.dart';
import '../../features/classroom/views/ai_settings_screen.dart';
import '../../features/classroom/views/attempt_screen.dart';
import '../../features/classroom/views/study_screen.dart';
import '../../features/classroom/views/lessons_screen.dart';
import '../../features/classroom/views/question_bank_screen.dart';
import '../../features/classroom/views/quiz_detail_screen.dart';
import '../../features/classroom/views/quiz_editor_screen.dart';
import '../../features/classroom/views/quizzes_screen.dart';
import '../../features/classroom/views/review_screen.dart';
import 'app_shell.dart';

/// Where a router built after an account change starts. Null on a normal app start.
final startLocationProvider = Provider<String?>((ref) => null);

/// Builds the router. Signed-out people are sent to /sign-in when they ask for /account,
/// and signed-in people are sent to /account when they open /sign-in.
GoRouter buildRouter(Ref ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(
    authControllerProvider.select((s) => s.user?.id),
    (_, _) => refresh.value++,
  );
  ref.listen(
    authControllerProvider.select((s) => s.recovery),
    (_, _) => refresh.value++,
  );
  ref.onDispose(refresh.dispose);

  final start = ref.read(startLocationProvider);

  return GoRouter(
    initialLocation: start,
    overridePlatformDefaultLocation: start != null,
    refreshListenable: refresh,
    redirect: (context, state) {
      final signedIn = ref.read(authControllerProvider).user != null;
      final path = state.matchedLocation;
      // A password-reset link signs the person in for one purpose: choosing a new password.
      if (ref.read(authControllerProvider).recovery &&
          path != '/reset-password') {
        return '/reset-password';
      }
      const protectedPaths = [
        '/account',
        '/profile',
        '/privacy',
        '/verify',
        '/profile/resume',
        '/staff/verifications',
        '/staff/moderation',
      ];
      final needsSignIn =
          protectedPaths.contains(path) ||
          path == '/forum' ||
          path.startsWith('/forum/') ||
          path.startsWith('/profile') ||
          path.startsWith('/members/') ||
          path.startsWith('/notifications') ||
          path.startsWith('/events') ||
          path.startsWith('/meetings') ||
          path.startsWith('/mentors') ||
          path.startsWith('/business') ||
          path.startsWith('/announcements') ||
          path.startsWith('/opportunities') ||
          path.startsWith('/referrals') ||
          path.startsWith('/ask/') ||
          path.startsWith('/staff/');
      // A shared link such as /opportunities/<id> shows only the sign-in screen to a signed-out
      // person; after signing in they land on it (only on a path inside this app).
      if (!signedIn && needsSignIn) {
        return path.startsWith('/opportunities')
            ? '/sign-in?next=${Uri.encodeComponent(state.uri.toString())}'
            : '/sign-in';
      }
      if (signedIn && path == '/sign-in') {
        final next = state.uri.queryParameters['next'];
        final safe =
            next != null && next.startsWith('/') && !next.startsWith('//');
        return safe ? next : '/account';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeView()),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => const ResetPasswordView(),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => SignInView(
          startCreating: state.uri.queryParameters['mode'] == 'create',
        ),
      ),
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: '/account',
            builder: (context, state) => const AccountView(),
          ),
          GoRoute(
            path: '/profile/offers',
            builder: (context, state) => const OffersScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/profile/edit/:section',
            builder: (context, state) =>
                switch (state.pathParameters['section']) {
                  'personal' => const PersonalEditScreen(),
                  'contact' => const ContactEditScreen(),
                  'objective' => const ObjectiveEditScreen(),
                  'education' => const EducationEditScreen(),
                  'employment' => const EmploymentEditScreen(),
                  'training' => const TrainingEditScreen(),
                  'skills' => const SkillsEditScreen(),
                  'languages' => const LanguagesEditScreen(),
                  'projects' => const ProjectsEditScreen(),
                  'references' => const ReferencesEditScreen(),
                  'cv' => const CvUploadScreen(),
                  _ => const ProfileScreen(),
                },
          ),
          GoRoute(
            path: '/members/:id',
            builder: (context, state) =>
                MemberProfileScreen(userId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/privacy',
            builder: (context, state) => const PrivacyView(),
          ),
          GoRoute(
            path: '/verify',
            builder: (context, state) => const VerifyView(),
          ),
          GoRoute(
            path: '/profile/resume',
            builder: (context, state) => const ResumeView(),
          ),
          GoRoute(
            path: '/staff/verifications',
            builder: (context, state) => const StaffQueueView(),
          ),
          GoRoute(
            path: '/staff/moderation',
            builder: (context, state) => const ModerationQueueScreen(),
          ),
          // F4. Fixed paths come before '/opportunities/:id'.
          GoRoute(
            path: '/opportunities',
            builder: (context, state) => const OpportunityListScreen(),
          ),
          GoRoute(
            path: '/opportunities/post',
            builder: (context, state) => const PostOpportunityScreen(),
          ),
          GoRoute(
            path: '/opportunities/mine',
            builder: (context, state) => const MyPostsScreen(),
          ),
          GoRoute(
            path: '/business',
            builder: (context, state) => const BusinessHomeScreen(),
          ),
          GoRoute(
            path: '/business/category/:id',
            builder: (context, state) => BusinessCategoryScreen(
              categoryId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/business/new',
            builder: (context, state) => const PostBusinessScreen(),
          ),
          GoRoute(
            path: '/business/edit',
            builder: (context, state) =>
                PostBusinessScreen(editing: state.extra as BusinessListing?),
          ),
          GoRoute(
            path: '/business/mine',
            builder: (context, state) => const MyBusinessesScreen(),
          ),
          GoRoute(
            path: '/business/:id',
            builder: (context, state) =>
                BusinessDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes',
            builder: (context, state) => const MyClassesScreen(),
          ),
          GoRoute(
            path: '/classes/join',
            builder: (context, state) => const JoinClassScreen(),
          ),
          GoRoute(
            path: '/classes/new',
            builder: (context, state) => const CreateClassScreen(),
          ),
          GoRoute(
            path: '/classes/teacher-request',
            builder: (context, state) => const RequestTeacherScreen(),
          ),
          GoRoute(
            path: '/classes/:id',
            builder: (context, state) =>
                ClassHomeScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/announce',
            builder: (context, state) =>
                AnnouncementComposeScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/material',
            builder: (context, state) =>
                MaterialAddScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/assignment/new',
            builder: (context, state) =>
                AssignmentEditorScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/ai',
            builder: (context, state) => AiSettingsScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/ai/quiz/:did',
            builder: (context, state) =>
                AiQuizDraftScreen(classId: state.pathParameters['id']!, draftId: state.pathParameters['did']!),
          ),
          GoRoute(
            path: '/classes/:id/study',
            builder: (context, state) => StudyScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/lessons',
            builder: (context, state) => LessonsScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/questions',
            builder: (context, state) => QuestionBankScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/quizzes',
            builder: (context, state) => QuizzesScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/quiz/new',
            builder: (context, state) => QuizEditorScreen(classId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/classes/:id/quizzes/:qid',
            builder: (context, state) =>
                QuizDetailScreen(classId: state.pathParameters['id']!, quizId: state.pathParameters['qid']!),
          ),
          GoRoute(
            path: '/classes/:id/quizzes/:qid/attempt/:aid',
            builder: (context, state) => AttemptScreen(
              classId: state.pathParameters['id']!,
              quizId: state.pathParameters['qid']!,
              attemptId: state.pathParameters['aid']!,
            ),
          ),
          GoRoute(
            path: '/classes/:id/quizzes/:qid/review/:aid',
            builder: (context, state) => ReviewScreen(
              classId: state.pathParameters['id']!,
              quizId: state.pathParameters['qid']!,
              attemptId: state.pathParameters['aid']!,
            ),
          ),
          GoRoute(
            path: '/classes/:id/assignments/:aid',
            builder: (context, state) => AssignmentDetailScreen(
              classId: state.pathParameters['id']!,
              assignmentId: state.pathParameters['aid']!,
            ),
          ),
          GoRoute(
            path: '/classes/:id/assignments/:aid/edit',
            builder: (context, state) => AssignmentEditorScreen(
              classId: state.pathParameters['id']!,
              editing: state.extra as Assignment?,
            ),
          ),
          GoRoute(
            path: '/classes/:id/assignments/:aid/grade',
            builder: (context, state) => GradingScreen(
              classId: state.pathParameters['id']!,
              assignmentId: state.pathParameters['aid']!,
            ),
          ),
          GoRoute(
            path: '/classes/:id/exam/new',
            builder: (context, state) => ExamEditorScreen(
              classId: state.pathParameters['id']!,
              editing: state.extra as Exam?,
            ),
          ),
          GoRoute(
            path: '/classes/:id/exams/:eid/scores',
            builder: (context, state) => ScoreEntryScreen(
              classId: state.pathParameters['id']!,
              exam: state.extra as Exam,
            ),
          ),
          GoRoute(
            path: '/classes/:id/gradebook',
            builder: (context, state) => GradebookScreen(
              classId: state.pathParameters['id']!,
              asTeacher: (state.extra as bool?) ?? false,
            ),
          ),
          GoRoute(
            path: '/classes/:id/attendance',
            builder: (context, state) => AttendanceScreen(
              classId: state.pathParameters['id']!,
              canWrite: (state.extra as bool?) ?? false,
            ),
          ),
          GoRoute(
            path: '/classes/:id/progress',
            builder: (context, state) => ProgressScreen(
              classId: state.pathParameters['id']!,
              canWrite: (state.extra as bool?) ?? false,
            ),
          ),
          GoRoute(
            path: '/staff/classroom',
            builder: (context, state) => const StaffCountsScreen(),
          ),
          GoRoute(
            path: '/upcoming',
            builder: (context, state) => const UpcomingScreen(),
          ),
          GoRoute(
            path: '/staff/teachers',
            builder: (context, state) => const TeacherApprovalQueueScreen(),
          ),
          GoRoute(
            path: '/staff/business',
            builder: (context, state) => const BusinessModerationScreen(),
          ),
          GoRoute(
            path: '/staff/business/categories',
            builder: (context, state) => const CategoryAdminScreen(),
          ),
          GoRoute(
            path: '/opportunities/edit',
            builder: (context, state) =>
                PostOpportunityScreen(editing: state.extra as Opportunity?),
          ),
          GoRoute(
            path: '/opportunities/:id',
            builder: (context, state) =>
                OpportunityDetailScreen(id: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/opportunities/:id/referral',
            builder: (context, state) => ReferralRequestScreen(
              opportunityId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/referrals/mine',
            builder: (context, state) => const MyReferralsScreen(),
          ),
          GoRoute(
            path: '/referrals/inbox',
            builder: (context, state) => const ReferralInboxScreen(),
          ),
          GoRoute(
            path: '/staff/opportunities',
            builder: (context, state) => const OpportunityModerationScreen(),
          ),
          GoRoute(
            path: '/staff/placements',
            builder: (context, state) => const PlacementReviewScreen(),
          ),
          GoRoute(
            path: '/staff/scam-keywords',
            builder: (context, state) => const ScamKeywordsScreen(),
          ),
          GoRoute(
            path: '/meetings',
            builder: (context, state) => const MeetingsScreen(),
          ),
          GoRoute(
            path: '/mentors',
            builder: (context, state) => const MentorsScreen(),
          ),
          GoRoute(
            path: '/meetings/new',
            builder: (context, state) => const MeetingRequestScreen(),
          ),
          GoRoute(
            path: '/events',
            builder: (context, state) => const EventsScreen(),
          ),
          GoRoute(
            path: '/staff/events/new',
            builder: (context, state) => const EventFormScreen(),
          ),
          GoRoute(
            path: '/announcements',
            builder: (context, state) => const AnnouncementsScreen(),
          ),
          GoRoute(
            path: '/staff/impact',
            builder: (context, state) => const ImpactScreen(),
          ),
          GoRoute(
            path: '/notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: '/staff/settings',
            builder: (context, state) => const PostingSettingScreen(),
          ),
          GoRoute(
            path: '/forum',
            builder: (context, state) => const ForumHomeScreen(),
          ),
          // '/forum/ask' must come before '/forum/:id', or "ask" would be read as an id.
          GoRoute(
            path: '/forum/ask',
            builder: (context, state) => const AskQuestionScreen(),
          ),
          GoRoute(
            path: '/ask/inbox',
            builder: (context, state) => const AskInboxScreen(),
          ),
          GoRoute(
            path: '/forum/:id',
            builder: (context, state) =>
                QuestionDetailScreen(questionId: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
}

final routerProvider = Provider<GoRouter>(buildRouter);
