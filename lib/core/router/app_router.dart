import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/admin/presentation/admin_dashboard.dart';
import '../../features/cobrador/presentation/cobrador_screen.dart';
import '../../features/associado/presentation/associado_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../shared/models/profile_model.dart';

// Nomes das rotas — evita strings soltas no código
class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const admin = '/admin';
  static const cobrador = '/cobrador';
  static const associado = '/associado';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.login,
    // refreshListenable faz o router recalcular o redirect
    // toda vez que a sessão mudar (login/logout)
    refreshListenable: _RouterRefreshStream(
      ref.watch(authSessionProvider.stream),
    ),
    redirect: (context, state) {
      final profileAsync = ref.read(profileProvider);
      final sessionAsync = ref.read(authSessionProvider);

      // Se ainda está carregando, não redireciona
      final session = sessionAsync.valueOrNull;
      final isOnAuthRoute = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register;

      // Sem sessão → manda para login
      if (session == null) {
        return isOnAuthRoute ? null : AppRoutes.login;
      }

      // Com sessão mas ainda carregando o profile → aguarda
      final profile = profileAsync.valueOrNull;
      if (profile == null) return null;

      // Já está na tela certa para sua role → não redireciona
      final destination = _routeForRole(profile.role);
      if (state.matchedLocation == destination) return null;

      // Está em tela de auth com sessão ativa → redireciona para sua tela
      if (isOnAuthRoute) return destination;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.admin,
        builder: (_, __) => const AdminDashboard(),
      ),
      GoRoute(
        path: AppRoutes.cobrador,
        builder: (_, __) => const CobradorScreen(),
      ),
      GoRoute(
        path: AppRoutes.associado,
        builder: (_, __) => const AssociadoScreen(),
      ),
    ],
  );
});

// Retorna a rota correta para cada role
String _routeForRole(UserRole role) {
  switch (role) {
    case UserRole.admin:
      return AppRoutes.admin;
    case UserRole.cobrador:
      return AppRoutes.cobrador;
    case UserRole.associado:
      return AppRoutes.associado;
  }
}

// Helper: converte Stream em Listenable para o GoRouter escutar
class _RouterRefreshStream extends ChangeNotifier {
  _RouterRefreshStream(Stream stream) {
    stream.listen((_) => notifyListeners());
  }
}