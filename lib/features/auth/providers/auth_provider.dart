import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository.fromSupabase();
});

final authStateProvider = StreamProvider<AppAuthState>((ref) async* {
  final repository = ref.watch(authRepositoryProvider);

  await for (final event in repository.authStateChanges) {
    final session = event.session;

    if (session == null) {
      yield const AppAuthState.unauthenticated();
      continue;
    }

    final profile = await repository.fetchMyProfile(session.user.id);
    yield AppAuthState.authenticated(
      userId: session.user.id,
      role: profile?.role ?? 'associado',
    );
  }
});

class AppAuthState {
  const AppAuthState({
    required this.isAuthenticated,
    this.userId,
    this.role,
  });

  final bool isAuthenticated;
  final String? userId;
  final String? role;

  const AppAuthState.unauthenticated()
      : isAuthenticated = false,
        userId = null,
        role = null;

  const AppAuthState.authenticated({
    required String userId,
    required String role,
  })  : isAuthenticated = true,
        userId = userId,
        role = role;
}
