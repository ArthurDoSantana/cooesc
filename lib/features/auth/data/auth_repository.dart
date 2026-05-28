import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/models/profile_model.dart';
import '../../../core/supabase/supabase_client.dart';

class AuthRepository {
  AuthRepository(this._client);

  final SupabaseClient _client;

  factory AuthRepository.fromSupabase() {
    return AuthRepository(SupabaseClientFactory.client);
  }

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Future<Session?> signIn({required String email, required String password}) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    return response.session;
  }

  Future<Session?> signUp({required String email, required String password, required String nome}) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'nome': nome},
    );
    return response.session;
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<ProfileModel?> fetchMyProfile(String userId) async {
    final response = await _client.from('profiles').select().eq('id', userId).maybeSingle();
    if (response == null) {
      return null;
    }
    return ProfileModel.fromMap(response);
  }
}
