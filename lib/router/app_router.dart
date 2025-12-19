import 'package:book_shoppy/features/auth/cubit/auth_cubit.dart';
import 'package:book_shoppy/features/auth/login_page.dart';
import 'package:book_shoppy/features/auth/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final AuthCubit authCubit;

  AppRouter(this.authCubit);
  GoRouter get router => GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    ],
    redirect: (context, state) {
      final loggedIn = authCubit.isLoggedIn();
      final loggingIn = state.uri.path == '/login';

      if (!loggedIn && !loggingIn) return '/login';
      if (loggedIn && loggingIn) {
        return '/';
      }
      return null;
    },
  );
}
