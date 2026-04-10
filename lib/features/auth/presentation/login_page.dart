import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/validators.dart';
import '../domain/auth_controller.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioController = TextEditingController();
  final _senhaController = TextEditingController();

  @override
  void dispose() {
    _usuarioController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usuarioController,
                decoration: const InputDecoration(labelText: 'Usuário ou CPF'),
                validator: Validators.requiredField,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _senhaController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Senha'),
                validator: Validators.requiredField,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: authState.loading ? null : _login,
                child: const Text('Entrar'),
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
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    // showDialog(
    //   context: context,
    //   barrierDismissible: false,
    //   builder: (_) => const Center(
    //     child: Card(
    //       child: Padding(
    //         padding: EdgeInsets.all(24),
    //         child: CircularProgressIndicator(),
    //       ),
    //     ),
    //   ),
    // );

    final ok = await ref
        .read(authControllerProvider.notifier)
        .login(
          usuario: _usuarioController.text.trim(),
          senha: _senhaController.text.trim(),
        );

    if (!mounted) return;
    Navigator.of(context, rootNavigator: true).pop(); // fecha loading

    if (ok) {
      context.go('/central');
    } else {
      final msg =
          ref.read(authControllerProvider).error ?? 'Erro ao efetuar login';
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Erro'),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}
