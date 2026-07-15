import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/routing/error_route_screen.dart';
import 'package:insta_soft_app/features/login/presentation/view/login_screen.dart';

class RouterGenerationConfig {
  RouterGenerationConfig._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.login,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.error,
        name: AppRoutes.error,
        builder: (context, state) {
          final error = state.extra is String ? state.extra as String : null;
          return ErrorRouteScreen(error: error);
        },
      ),
    ],
    errorBuilder: (context, state) =>
        ErrorRouteScreen(error: state.error?.toString()),
  );
}
