# Ajuste do fluxo de login

## Problema observado

Ao clicar em `Entrar` na tela de login, o aplicativo estava indo para `/central` antes de concluir corretamente a chamada assíncrona:

```dart
final result = await _api.login(LoginDto(usuario: usuario, senha: senha));
```

Além disso:

- o loading nem sempre aparecia corretamente;
- a tela de login não permanecia estável durante a requisição;
- o erro retornado pela API não era exibido de forma confiável para o usuário.

## Causa do problema

O problema era a combinação de três fatores:

### 1. O loading do login dependia do estado global de autenticação

Antes, o `AuthController.login()` alterava `state.loading = true` logo no início da operação.

Isso fazia o estado global de autenticação mudar enquanto o `await _api.login(...)` ainda estava em andamento. Como a tela e o roteamento observavam esse estado, o fluxo ficava sujeito a reconstruções e efeitos colaterais no meio da requisição.

### 2. Havia sessão/token anterior interferindo no fluxo

O estado de autenticação podia continuar carregando ou preservando informações de sessão anterior até o momento do novo login. Isso podia fazer o app se comportar como se já houvesse autenticação válida em andamento.

### 3. O controle de navegação não estava totalmente isolado na `login_page`

Mesmo com o `await` dentro do método `_login()`, a navegação não estava protegida apenas pela resposta final da operação. O fluxo dependia também de mudanças no estado global de autenticação.

## Como foi resolvido

## 1. O loading do login passou a ser local da `login_page`

Arquivo:
[login_page.dart](D:/Projetos/Projeto%20MCAVCM/Aplicativo/MCAVCMapp/lib/features/auth/presentation/login_page.dart:15)

Foi criada a flag local:

```dart
bool _isSubmitting = false;
```

No início do `_login()`:

```dart
setState(() {
  _isSubmitting = true;
});
```

No final da requisição:

```dart
setState(() {
  _isSubmitting = false;
});
```

Com isso:

- o loading ficou sob controle exclusivo da própria tela;
- o botão `Entrar` é desabilitado durante a requisição;
- a tela permanece no login enquanto a API responde;
- o overlay com `CircularProgressIndicator` aparece de forma previsível.

## 2. O `AuthController.login()` deixou de usar `loading` global nessa operação

Arquivo:
[auth_controller.dart](D:/Projetos/Projeto%20MCAVCM/Aplicativo/MCAVCMapp/lib/features/auth/domain/auth_controller.dart:48)

O método foi ajustado para:

- limpar token antigo antes de iniciar um novo login;
- limpar sessão anterior com `clearSession: true`;
- limpar erro anterior com `clearError: true`;
- atualizar `token` e `user` somente depois que a API retorna com sucesso;
- salvar apenas a mensagem de erro quando o login falha.

Trecho conceitual do novo fluxo:

```dart
await _tokenStorage.clearToken();
state = state.copyWith(
  initialized: true,
  clearSession: true,
  clearError: true,
);

final result = await _api.login(...);
```

Ou seja, durante a chamada do login o controller não força mais o estado global `loading`, evitando interferência no fluxo visual e de navegação.

## 3. A navegação para `/central` ficou condicionada apenas ao retorno `true`

Arquivo:
[login_page.dart](D:/Projetos/Projeto%20MCAVCM/Aplicativo/MCAVCMapp/lib/features/auth/presentation/login_page.dart:109)

Agora a lógica efetiva é:

```dart
final ok = await ref.read(authControllerProvider.notifier).login(...);

if (ok) {
  context.go('/central');
}
```

Isso garante que:

- o app espera a conclusão do `await`;
- só navega depois do retorno real do login;
- se o login falhar, permanece na tela atual.

## 4. O erro da API passou a ser mostrado ao usuário

Arquivos:
[auth_api.dart](D:/Projetos/Projeto%20MCAVCM/Aplicativo/MCAVCMapp/lib/features/auth/data/auth_api.dart:24)
[login_page.dart](D:/Projetos/Projeto%20MCAVCM/Aplicativo/MCAVCMapp/lib/features/auth/presentation/login_page.dart:134)

Na API:

- foi melhorado o tratamento de erros HTTP;
- foram tratados timeout, falha de conexão e resposta inválida;
- a mensagem do body da API passou a ser extraída quando possível.

Na tela:

- ao falhar, a mensagem é lida de `authState.error`;
- a tela exibe um `AlertDialog` com o erro;
- a mensagem também fica visível no bloco de erro inline.

## Resultado final

Depois do ajuste:

- ao clicar em `Entrar`, o loading inicia corretamente;
- a tela continua na `login_page` durante toda a chamada assíncrona;
- o app só vai para `/central` se `login()` retornar `true`;
- em caso de erro, a navegação não acontece;
- o usuário recebe a mensagem de erro retornada pelo backend.

## Resumo técnico

O erro não estava no `await` em si.

O problema era que o fluxo de login ainda dependia de mudanças globais de estado durante a requisição. Ao mover o loading para a própria `login_page` e deixar o `AuthController` atualizar a sessão apenas depois do retorno da API, a navegação passou a obedecer exatamente o resultado do login.
