import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:mcavcmapp/features/auth/domain/entities/contato_de_emergencia_dto.dart';

import '../../../core/utils/input_masks.dart';
import '../../../core/utils/validators.dart';
import '../data/register_dto.dart';
import '../domain/auth_controller.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key, this.isUpdate = false});
  final bool isUpdate;

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _cpf = TextEditingController();
  final _celular = TextEditingController();
  final _dataNascimento = TextEditingController();
  final _rua = TextEditingController();
  final _numero = TextEditingController();
  final _complemento = TextEditingController();
  final _bairro = TextEditingController();
  final _cidade = TextEditingController();
  final _estado = TextEditingController();
  final _usuario = TextEditingController();
  final _senha = TextEditingController();
  final _contatoNome = TextEditingController();
  final _contatoCelular = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isUpdate) {
      final user = ref.read(authControllerProvider).user;
      if (user != null) {
        _nome.text = user.nome;
        _cpf.text = user.cpf;
        _celular.text = user.celular;
        _dataNascimento.text = DateFormat(
          'dd/MM/yyyy',
        ).format(user.dataNascimento);
        _rua.text = user.rua;
        _numero.text = user.numeroCasa;
        _bairro.text = user.bairro;
        _cidade.text = user.cidade;
        _estado.text = user.estado;
        _usuario.text = user.usuario;
        _senha.text = user.senha;
        if (user.contatoDeEmergenciaList != null &&
            user.contatoDeEmergenciaList!.isNotEmpty) {
          _contatoNome.text = user.contatoDeEmergenciaList!.first.nome;
          _contatoCelular.text = user.contatoDeEmergenciaList!.first.celular;
        }
      }
    }
  }

  @override
  void dispose() {
    _nome.dispose();
    _cpf.dispose();
    _celular.dispose();
    _dataNascimento.dispose();
    _rua.dispose();
    _numero.dispose();
    _complemento.dispose();
    _bairro.dispose();
    _cidade.dispose();
    _estado.dispose();
    _usuario.dispose();
    _senha.dispose();
    _contatoNome.dispose();
    _contatoCelular.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isUpdate ? 'Atualizar cadastro' : 'Cadastro'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _field(
                  controller: _nome,
                  label: 'Nome completo',
                  validator: Validators.fullName,
                ),
                _field(
                  controller: _cpf,
                  label: 'CPF',
                  validator: Validators.cpf,
                  inputFormatters: [cpfMask],
                  keyboardType: TextInputType.number,
                ),
                _field(
                  controller: _celular,
                  label: 'Celular',
                  validator: Validators.phoneComplete,
                  inputFormatters: [phoneMask],
                  keyboardType: TextInputType.number,
                ),
                _field(
                  controller: _dataNascimento,
                  label: 'Data de nascimento',
                  validator: Validators.dateOfBirth,
                  inputFormatters: [dateMask],
                  keyboardType: TextInputType.number,
                ),
                _field(
                  controller: _rua,
                  label: 'Rua',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _numero,
                  label: 'Número',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _complemento,
                  label: 'Complemento',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _bairro,
                  label: 'Bairro',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _cidade,
                  label: 'Cidade',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _estado,
                  label: 'Estado',
                  validator: Validators.requiredField,
                ),
                _field(
                  controller: _usuario,
                  label: 'Usuário',
                  validator: Validators.username,
                ),
                _field(
                  controller: _senha,
                  label: 'Senha',
                  validator: Validators.password,
                  obscureText: true,
                ),
                const SizedBox(height: 14),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Contato de emergência (opcional)'),
                ),
                const SizedBox(height: 8),
                _field(
                  controller: _contatoNome,
                  label: 'Nome do contato',
                  validator: _validateEmergencyName,
                ),
                _field(
                  controller: _contatoCelular,
                  label: 'Celular do contato',
                  validator: _validateEmergencyPhone,
                  inputFormatters: [phoneMask],
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: authState.loading ? null : _submit,
                  child: Text(widget.isUpdate ? 'Atualizar' : 'Cadastrar'),
                ),
                if ((authState.error ?? '').isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    authState.error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    List<TextInputFormatter>? inputFormatters,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        validator: validator,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        obscureText: obscureText,
      ),
    );
  }

  String? _validateEmergencyName(String? value) {
    final hasAny =
        _contatoNome.text.trim().isNotEmpty ||
        _contatoCelular.text.trim().isNotEmpty;
    if (!hasAny) return null;
    return Validators.requiredField(value);
  }

  String? _validateEmergencyPhone(String? value) {
    final hasAny =
        _contatoNome.text.trim().isNotEmpty ||
        _contatoCelular.text.trim().isNotEmpty;
    if (!hasAny) return null;
    return Validators.phoneComplete(value);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (!Validators.isCpfValid(_cpf.text)) {
      await showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Atenção'),
          content: const Text('CPF inválido'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    if (!widget.isUpdate) {
      final smsOk = await _runSmsValidation();
      if (!smsOk) return;
    }

    final dobParts = _dataNascimento.text.split('/');
    final dob = DateTime(
      int.parse(dobParts[2]),
      int.parse(dobParts[1]),
      int.parse(dobParts[0]),
    );
    final mergedNumero = '${_numero.text.trim()} ${_complemento.text.trim()}'
        .trim();

    List<ContatoDeEmergenciaDto>? contatoList;
    if (_contatoNome.text.trim().isNotEmpty ||
        _contatoCelular.text.trim().isNotEmpty) {
      contatoList = [
        ContatoDeEmergenciaDto(
          nome: _contatoNome.text.trim(),
          celular: Validators.onlyDigits(_contatoCelular.text),
        ),
      ];
    }

    final dto = RegisterDto(
      nome: _nome.text.trim(),
      cpf: Validators.onlyDigits(_cpf.text),
      celular: Validators.onlyDigits(_celular.text),
      dataNascimento: dob,
      rua: _rua.text.trim(),
      numeroCasa: mergedNumero,
      bairro: _bairro.text.trim(),
      cidade: _cidade.text.trim(),
      estado: _estado.text.trim(),
      usuario: _usuario.text.trim(),
      senha: _senha.text.trim(),
      contatoDeEmergenciaList: contatoList,
    );

    final controller = ref.read(authControllerProvider.notifier);
    final ok = widget.isUpdate
        ? await controller.update(dto)
        : await controller.register(dto);
    if (!mounted) return;
    if (ok) {
      final msg = widget.isUpdate
          ? 'Cadastro atualizado com sucesso'
          : 'Cadastro realizado com sucesso';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      context.go(widget.isUpdate ? '/central' : '/login');
    }
  }

  Future<bool> _runSmsValidation() async {
    final controller = ref.read(authControllerProvider.notifier);
    final celularDigits = Validators.onlyDigits(_celular.text);
    final smsSent = await controller.sendSmsCode(celularDigits);
    if (!smsSent) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível enviar o SMS.')),
        );
      }
      return false;
    }

    var attempts = 0;
    while (attempts < 6) {
      final code = await _showCodeDialog();
      if (code == null) return false;
      final valid = await controller.verifySmsCode(
        celularDigits: celularDigits,
        code: code,
      );
      if (valid) return true;
      attempts++;

      if (!mounted) return false;
      if (attempts == 3) {
        await controller.sendSmsCode(celularDigits);
        if (!mounted) return false;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Foi enviado um novo código, digite corretamente.'),
          ),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Código inválido')));
      }
    }
    return false;
  }

  Future<String?> _showCodeDialog() async {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final code = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Verificação SMS'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: const InputDecoration(
                labelText: 'Digite código enviado por SMS para seu celular',
              ),
              validator: (value) {
                if (value == null || value.trim().length != 4) {
                  return 'Código inválido';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, controller.text.trim());
                }
              },
              child: const Text('Validar'),
            ),
          ],
        );
      },
    );
    controller.dispose();
    return code;
  }
}
