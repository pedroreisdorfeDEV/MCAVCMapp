import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GuestHomePage extends StatelessWidget {
  const GuestHomePage({super.key});

  static const _aboutText =
      'Esse aplicativo tem como objetivo avisar de maneira mais rápida possível a delegacia mais próxima da vítima quando a mesma estiver sendo violentada.\n\n'
      'A forma como o alerta é acionado só é explicada dentro do login e com a digital da pessoa ou senha.\n\n'
      'Ao ativar um alarme no ato do crime, o mesmo é enviado então para a delegacia mais próxima. Mesmo que a polícia não possa atender o ocorrido no momento, fica registrado a localização exata do crime, bem como data e horário.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MCAVCM')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 8),
            const Text(
              'Aplicativo para ajudar na proteção e controle dos abusos e violências contra as mulheres',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.push('/login'),
              child: const Text('Logar'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => context.push('/register'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
              ),
              child: const Text('Criar cadastro'),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Objetivo e funcionalidade',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 8),
            const Expanded(
              child: SingleChildScrollView(
                child: Text(_aboutText, style: TextStyle(height: 1.4)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
