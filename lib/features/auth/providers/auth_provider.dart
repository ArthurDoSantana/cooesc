import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/supabase/supabase_client.dart';
import '../../../shared/models/profile_model.dart';
import '../data/auth_repository.dart';

// Provedor do repositório (instância única)
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

// Provedor da sessão atual do Supabase
// Fica escutando mudanças em tempo real (login, logout, token refresh)
final authSessionProvider = StreamProvider<Session?>((ref) {
  return supabase.auth.onAuthStateChange.map((event) => event.session);
});

// Provedor do profile do usuário logado
// Só busca quando há sessão ativa
final profileProvider = FutureProvider<ProfileModel?>((ref) async {
  final sessionAsync = ref.watch(authSessionProvider);

  return sessionAsync.when(
    data: (session) {
      if (session == null) return null;
      return ref.read(authRepositoryProvider).fetchProfile(session.user.id);
    },
    loading: () => null,
    error: (_, __) => null,
  );
});