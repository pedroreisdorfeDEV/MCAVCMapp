import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../auth/domain/auth_controller.dart';

class CentralPage extends ConsumerWidget {
  const CentralPage({super.key});

  static const _description =
      'Esse aplicativo tem como objetivo avisar de maneira mais rápida possível a delegacia mais próxima da vítima quando a mesma estiver sendo violentada.\n\n'
      'A forma como o alerta é acionado só é explicado dentro do login e com a digital da pessoa ou senha.\n\n'
      'Ao ativar um alarme no ato do crime, o mesmo é enviado então para a delegacia mais próxima. Mesmo que a polícia não possa atender o ocorrido no momento, fica registrado a localização exata do crime, bem como data e horário, sendo construído então um painel de controle para monitoramento de todo o estado brasileiro.';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Página Inicial')),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              ListTile(
                title: const Text('Página Inicial'),
                onTap: () => context.go('/central'),
              ),
              ListTile(
                title: const Text('Atualizar Cadastro'),
                onTap: () => context.go('/update'),
              ),
              ListTile(
                title: const Text('Sair'),
                onTap: () async {
                  await ref.read(authControllerProvider.notifier).logout();
                  if (context.mounted) context.go('/');
                },
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Monitoramento e Controle de Abuso e Violência Contra Mulheres',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Acionar alarme: em implementação'),
                  ),
                );
              },
              child: const Text('Acionar alarme'),
            ),
            const SizedBox(height: 12),
            const Text(
              'É muito importante para ajudar na sua segurança os contatos de emergência, que serão avisados se ocorrer algo grave com você ao mesmo tempo que a polícia é contada. Se você não cadastrou nenhum contato, cadastre atualizando seus dados.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 14),
            const Expanded(
              child: SingleChildScrollView(
                child: Text(_description, style: TextStyle(height: 1.4)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
