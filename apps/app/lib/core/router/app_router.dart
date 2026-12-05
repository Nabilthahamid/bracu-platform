import 'package:go_router/go_router.dart';

import '../../features/home/views/home_view.dart';

GoRouter buildRouter() => GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const HomeView())],
);
