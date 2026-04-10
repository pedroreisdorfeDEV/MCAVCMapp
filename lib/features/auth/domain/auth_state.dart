import 'package:mcavcmapp/features/auth/domain/entities/usuario_dto.dart';

class AuthState {
  final bool initialized;
  final bool loading;
  final String? token;
  final UsuarioDto? user;
  final String? error;

  const AuthState({
    this.initialized = false,
    this.loading = false,
    this.token,
    this.user,
    this.error,
  });

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  AuthState copyWith({
    bool? initialized,
    bool? loading,
    String? token,
    UsuarioDto? user,
    String? error,
    bool clearError = false,
    bool clearSession = false,
  }) {
    return AuthState(
      initialized: initialized ?? this.initialized,
      loading: loading ?? this.loading,
      token: clearSession ? null : (token ?? this.token),
      user: clearSession ? null : (user ?? this.user),
      error: clearError ? null : (error ?? this.error),
    );
  }
}
