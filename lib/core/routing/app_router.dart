import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/domain/auth_controller.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/register_page.dart';
import '../../features/home/presentation/central_page.dart';
import '../../features/home/presentation/guest_home_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const GuestHomePage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/central',
        builder: (context, state) => const CentralPage(),
      ),
      GoRoute(
        path: '/update',
        builder: (context, state) => const RegisterPage(isUpdate: true),
      ),
    ],
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);

      if (!auth.initialized) return null;

      if (!auth.isLoggedIn &&
          (state.fullPath == '/central' || state.fullPath == '/update')) {
        return '/';
      }

      return null;
    },
  );
});
