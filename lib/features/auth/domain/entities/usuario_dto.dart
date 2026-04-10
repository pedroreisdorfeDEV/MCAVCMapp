import 'package:mcavcmapp/features/auth/domain/entities/contato_de_emergencia_dto.dart';

class UsuarioDto {
  final String userId;
  final String nome;
  final String cpf;
  final String celular;
  final DateTime dataNascimento;
  final int idade;
  final String rua;
  final String numeroCasa;
  final String bairro;
  final String cidade;
  final String estado;
  final String usuario;
  final String senha;
  final List<ContatoDeEmergenciaDto>? contatoDeEmergenciaList;

  UsuarioDto({
    required this.userId,
    required this.nome,
    required this.cpf,
    required this.celular,
    required this.dataNascimento,
    required this.idade,
    required this.rua,
    required this.numeroCasa,
    required this.bairro,
    required this.cidade,
    required this.estado,
    required this.usuario,
    required this.senha,
    this.contatoDeEmergenciaList,
  });

  factory UsuarioDto.fromJson(Map<String, dynamic> json) {
    return UsuarioDto(
      userId: (json['userId'] ?? '').toString(),
      nome: (json['nome'] ?? '').toString(),
      cpf: (json['cpf'] ?? '').toString(),
      celular: (json['celular'] ?? '').toString(),
      dataNascimento:
          DateTime.tryParse((json['dataNascimento'] ?? '').toString()) ??
          DateTime(1900),
      idade: json['idade'] is int
          ? json['idade'] as int
          : int.tryParse((json['idade'] ?? '0').toString()) ?? 0,
      rua: (json['rua'] ?? '').toString(),
      numeroCasa: (json['numeroCasa'] ?? '').toString(),
      bairro: (json['bairro'] ?? '').toString(),
      cidade: (json['cidade'] ?? '').toString(),
      estado: (json['estado'] ?? '').toString(),
      usuario: (json['usuario'] ?? '').toString(),
      senha: (json['senha'] ?? '').toString(),
      contatoDeEmergenciaList: (json['contatoDeEmergenciaList'] as List?)
          ?.map((x) => ContatoDeEmergenciaDto.fromJson(x))
          .toList(),
    );
  }
}
