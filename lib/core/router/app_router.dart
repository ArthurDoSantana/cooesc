import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/presentation/admin_dashboard.dart';
import '../../features/associado/presentation/associado_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/cobrador/presentation/cobrador_screen.dart';
import '../../features/auth/providers/auth_provider.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/register';
      final isAuthenticated = authState.valueOrNull?.isAuthenticated ?? false;
      final role = authState.valueOrNull?.role;

      if (!isAuthenticated) {
        return isLoggingIn ? null : '/login';
      }

      if (isLoggingIn) {
        return _rolePath(role);
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboard(),
      ),
      GoRoute(
        path: '/cobrador',
        builder: (context, state) => const CobradorScreen(),
      ),
      GoRoute(
        path: '/associado',
        builder: (context, state) => const AssociadoScreen(),
      ),
    ],
  );
});

String _rolePath(String? role) {
  switch (role) {
    case 'admin':
      return '/admin';
    case 'cobrador':
      return '/cobrador';
    case 'associado':
    default:
      return '/associado';
  }
}
