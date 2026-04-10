import 'package:mcavcmapp/features/auth/domain/entities/usuario_dto.dart';

class UsuarioLogadoDto {
  final UsuarioDto usuario;
  final String token;

  UsuarioLogadoDto({required this.usuario, required this.token});

  factory UsuarioLogadoDto.fromJson(Map<String, dynamic> json) {
    return UsuarioLogadoDto(
      usuario: UsuarioDto.fromJson(json['usuario'] ?? {}),
      token: (json['token'] ?? '').toString(),
    );
  }
}
