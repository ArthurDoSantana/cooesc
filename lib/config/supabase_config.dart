import 'package:supabase_flutter/supabase_flutter.dart';

/// Configuração centralizada do Supabase
class SupabaseConfig {
  // Substitua com suas credenciais do Supabase
  static const String projectUrl = 'YOUR_SUPABASE_PROJECT_URL';
  static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';

  /// Inicializa o Supabase
  /// Deve ser chamado no main() com WidgetsFlutterBinding.ensureInitialized()
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: projectUrl,
      anonKey: anonKey,
    );
  }

  /// Retorna a instância do cliente Supabase
  static SupabaseClient get client => Supabase.instance.client;

  /// Retorna a instância de autenticação
  static GotrueClient get auth => Supabase.instance.client.auth;
}
