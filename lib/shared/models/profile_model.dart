class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.nome,
    required this.email,
    required this.codigoAssociado,
    required this.role,
    required this.creditos,
    required this.createdAt,
  });

  final String id;
  final String nome;
  final String email;
  final String? codigoAssociado;
  final String role;
  final int creditos;
  final DateTime createdAt;

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'] as String,
      nome: (map['nome'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      codigoAssociado: map['codigo_associado'] as String?,
      role: (map['role'] as String?) ?? 'associado',
      creditos: (map['creditos'] as int?) ?? 0,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
