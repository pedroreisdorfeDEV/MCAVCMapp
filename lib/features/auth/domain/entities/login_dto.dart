class LoginDto {
  final String usuario;
  final String senha;

  LoginDto({required this.usuario, required this.senha});

  Map<String, dynamic> toJson() => {'Usuario': usuario, 'Senha': senha};
}