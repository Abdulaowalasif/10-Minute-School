import 'package:go_router/go_router.dart';

import 'package:projects/features/NoticeBoard/presentation/screen/notice_screen.dart';
import 'package:projects/routes/app_routes.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.NOTICE,
    routes: _routes.routes,
  );
}

class _routes {
  _routes._();

  static final List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.NOTICE,
      name: 'notice',
      builder: (context, state) => const NoticeScreen(),
    ),
  ];
}