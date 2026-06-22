/// Entidade de usuário
/// Representa um usuário da aplicação
class UserEntity {
  final String id;
  final String nome;
  final String email;
  final String codigoAssociado;
  final String role;
  final double creditos;
  final bool ativo;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserEntity({
    required this.id,
    required this.nome,
    required this.email,
    required this.codigoAssociado,
    required this.role,
    required this.creditos,
    required this.ativo,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Retorna se o usuário é admin
  bool get isAdmin => role == 'admin';

  /// Retorna se o usuário é cobrador
  bool get isCobrador => role == 'cobrador';

  /// Retorna se o usuário é associado
  bool get isAssociado => role == 'associado';

  @override
  String toString() {
    return 'UserEntity(id: $id, nome: $nome, email: $email, role: $role)';
  }
}
