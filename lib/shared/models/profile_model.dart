import 'package:equatable/equatable.dart';

enum UserRole { admin, cobrador, associado }

class ProfileModel extends Equatable {
  final String id;
  final String nome;
  final String email;
  final String? codigoAssociado;
  final UserRole role;
  final int creditos;

  const ProfileModel({
    required this.id,
    required this.nome,
    required this.email,
    this.codigoAssociado,
    required this.role,
    required this.creditos,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'] as String,
      nome: map['nome'] as String,
      email: map['email'] as String,
      codigoAssociado: map['codigo_associado'] as String?,
      role: UserRole.values.firstWhere(
        (e) => e.name == map['role'],
        orElse: () => UserRole.associado,
      ),
      creditos: map['creditos'] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [id, nome, email, codigoAssociado, role, creditos];
}