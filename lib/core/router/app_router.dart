import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/features/auth/presentation/screens/login_screen.dart';
import 'package:myapp/features/auth/presentation/screens/signup_screen.dart';
import 'package:myapp/features/home/presentation/screens/home_screen.dart';
import 'package:myapp/features/home/presentation/screens/splash_screen.dart';

class AppRouter {
  final User? user;

  AppRouter(this.user);

  late final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
    redirect: (context, state) {
      final isLoggedIn = user != null;
      final location = state.matchedLocation;

      // If we are on the splash screen, do nothing.
      if (location == '/splash') {
        return null;
      }

      final isLoggingIn = location == '/login' || location == '/signup';

      // If the user is not logged in and not trying to log in, redirect to the login page.
      if (!isLoggedIn && !isLoggingIn) {
        return '/login';
      }

      // If the user is logged in and trying to access login/signup, redirect to home.
      if (isLoggedIn && isLoggingIn) {
        return '/home';
      }

      // Otherwise, no redirect is needed.
      return null;
    },
  );
}
