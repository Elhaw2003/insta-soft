import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:insta_soft_app/core/di.dart';
import 'package:insta_soft_app/core/routing/app_routes.dart';
import 'package:insta_soft_app/core/routing/error_route_screen.dart';
import 'package:insta_soft_app/features/home/data/repo/home_repo.dart';
import 'package:insta_soft_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:insta_soft_app/features/home/presentation/view/home_screen.dart';
import 'package:insta_soft_app/features/login/data/repo/login_repo.dart';
import 'package:insta_soft_app/features/login/presentation/cubit/login_cubit.dart';
import 'package:insta_soft_app/features/login/presentation/view/login_screen.dart';

class RouterGenerationConfig {
  RouterGenerationConfig._();

  static GoRouter router({required bool isLoggedIn}) {
    return GoRouter(
      initialLocation: isLoggedIn ? AppRoutes.home : AppRoutes.login,
      routes: [
        GoRoute(
          path: AppRoutes.login,
          name: AppRoutes.login,
          builder: (context, state) => BlocProvider(
            create: (_) => LoginCubit(sl<LoginRepo>()),
            child: const LoginScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.home,
          name: AppRoutes.home,
          builder: (context, state) => BlocProvider(
            create: (_) => HomeCubit(sl<HomeRepo>()),
            child: const HomeScreen(),
          ),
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
}
