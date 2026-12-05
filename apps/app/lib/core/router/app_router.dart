import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/controllers/auth_controller.dart';
import '../../features/auth/views/account_view.dart';
import '../../features/auth/views/sign_in_view.dart';
import '../../features/forum/views/ask_question_screen.dart';
import '../../features/forum/views/forum_home_screen.dart';
import '../../features/forum/views/moderation_queue_screen.dart';
import '../../features/forum/views/question_detail_screen.dart';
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

/// Builds the router. Signed-out people are sent to /sign-in when they ask for /account,
/// and signed-in people are sent to /account when they open /sign-in.
GoRouter buildRouter(Ref ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(
    authControllerProvider.select((s) => s.user?.id),
    (_, _) => refresh.value++,
  );
  ref.onDispose(refresh.dispose);

  return GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) {
      final signedIn = ref.read(authControllerProvider).user != null;
      final path = state.matchedLocation;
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
          path.startsWith('/members/');
      if (!signedIn && needsSignIn) return '/sign-in';
      if (signedIn && path == '/sign-in') return '/account';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeView()),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => SignInView(
          startCreating: state.uri.queryParameters['mode'] == 'create',
        ),
      ),
      GoRoute(
        path: '/account',
        builder: (context, state) => const AccountView(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/profile/edit/:section',
        builder: (context, state) => switch (state.pathParameters['section']) {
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
      GoRoute(path: '/verify', builder: (context, state) => const VerifyView()),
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
        path: '/forum/:id',
        builder: (context, state) =>
            QuestionDetailScreen(questionId: state.pathParameters['id']!),
      ),
    ],
  );
}

final routerProvider = Provider<GoRouter>(buildRouter);
