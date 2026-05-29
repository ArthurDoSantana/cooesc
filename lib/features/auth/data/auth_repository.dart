import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/supabase/supabase_client.dart';
import '../../../shared/models/profile_model.dart';

class AuthRepository {
  // Login com email e senha
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Cadastro de novo usuário
  Future<void> signUp({
    required String nome,
    required String email,
    required String password,
  }) async {
    await supabase.auth.signUp(
      email: email,
      password: password,
      data: {'nome': nome}, // passado ao trigger para criar o profile
    );
  }

  // Logout
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  // Busca o profile do usuário logado (com a role)
  Future<ProfileModel?> fetchProfile(String userId) async {
    final data = await supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (data == null) return null;
    return ProfileModel.fromMap(data);
  }
}