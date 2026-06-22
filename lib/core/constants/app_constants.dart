/// Constantes gerais da aplicação
class AppConstants {
  // Roles
  static const String roleAdmin = 'admin';
  static const String roleCobrador = 'cobrador';
  static const String roleAssociado = 'associado';

  // Mensagens
  static const String appTitle = 'COOESC';
  static const String appName = 'Cooperativa de Transportes COOESC';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration debounceDelay = Duration(milliseconds: 500);
}
