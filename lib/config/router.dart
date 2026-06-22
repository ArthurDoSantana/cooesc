import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../presentation/pages/auth/login_page.dart';
import '../presentation/pages/auth/register_page.dart';
import '../presentation/pages/admin/admin_dashboard_page.dart';
import '../presentation/pages/cobrador/cobrador_home_page.dart';
import '../presentation/pages/associado/associado_home_page.dart';

/// Provider do GoRouter
/// Gerencia toda a navegação da app
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/auth/login',
    routes: [
      // Rotas de autenticação
      GoRoute(
        path: '/auth/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/auth/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),

      // Rotas protegidas (implementar depois com guards)
      GoRoute(
        path: '/admin/dashboard',
        name: 'admin_dashboard',
        builder: (context, state) => const AdminDashboardPage(),
      ),
      GoRoute(
        path: '/cobrador/home',
        name: 'cobrador_home',
        builder: (context, state) => const CobradorHomePage(),
      ),
      GoRoute(
        path: '/associado/home',
        name: 'associado_home',
        builder: (context, state) => const AssociadoHomePage(),
      ),
    ],
    // TODO: Implementar redirect por role
  );
});
