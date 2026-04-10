import 'package:mcavcmapp/features/auth/domain/entities/contato_de_emergencia_dto.dart';

class RegisterDto {
  final String nome;
  final String cpf;
  final String celular;
  final DateTime dataNascimento;
  final String rua;
  final String numeroCasa;
  final String bairro;
  final String cidade;
  final String estado;
  final String usuario;
  final String senha;
  final List<ContatoDeEmergenciaDto>? contatoDeEmergenciaList;

  RegisterDto({
    required this.nome,
    required this.cpf,
    required this.celular,
    required this.dataNascimento,
    required this.rua,
    required this.numeroCasa,
    required this.bairro,
    required this.cidade,
    required this.estado,
    required this.usuario,
    required this.senha,
    this.contatoDeEmergenciaList,
  });

  Map<String, dynamic> toJson() => {
    'Nome': nome,
    'CPF': cpf,
    'Celular': celular,
    'DataNascimento': dataNascimento.toIso8601String(),
    'Rua': rua,
    'NumeroCasa': numeroCasa,
    'Bairro': bairro,
    'Cidade': cidade,
    'Estado': estado,
    'Usuario': usuario,
    'Senha': senha,
    'ContatoDeEmergenciaList': contatoDeEmergenciaList
        ?.map((e) => e.toJson())
        .toList(),
  };
}
