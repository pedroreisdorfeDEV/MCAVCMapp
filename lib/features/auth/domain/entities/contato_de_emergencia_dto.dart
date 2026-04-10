class ContatoDeEmergenciaDto {
  final String nome;
  final String celular;

  ContatoDeEmergenciaDto({required this.nome, required this.celular});

  Map<String, dynamic> toJson() => {'Nome': nome, 'Celular': celular};

  factory ContatoDeEmergenciaDto.fromJson(Map<String, dynamic> json) {
    return ContatoDeEmergenciaDto(
      nome: (json['nome'] ?? json['Nome'] ?? '').toString(),
      celular: (json['celular'] ?? json['Celular'] ?? '').toString(),
    );
  }
}
