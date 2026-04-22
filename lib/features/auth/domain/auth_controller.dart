import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mcavcmapp/features/auth/domain/entities/login_dto.dart';

import '../../../core/storage/token_storage.dart';
import '../data/auth_api.dart';
import '../data/register_dto.dart';
import 'auth_state.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(
      api: ref.read(authApiProvider),
      tokenStorage: ref.read(tokenStorageProvider),
    )..initialize();
  },
);

class AuthController extends StateNotifier<AuthState> {
  AuthController({required AuthApi api, required TokenStorage tokenStorage})
    : _api = api,
      _tokenStorage = tokenStorage,
      super(const AuthState());

  final AuthApi _api;
  final TokenStorage _tokenStorage;

  Future<void> initialize() async {
    final token = await _tokenStorage.readToken();
    if (token == null || token.isEmpty) {
      state = state.copyWith(initialized: true, clearSession: true);
      return;
    }

    if (JwtDecoder.isExpired(token)) {
      await logout();
      state = state.copyWith(initialized: true);
      return;
    }

    state = state.copyWith(initialized: true, token: token);
  }

  Future<bool> login({required String usuario, required String senha}) async {
    try {
      await _tokenStorage.clearToken();
      state = state.copyWith(
        initialized: true,
        clearSession: true,
        clearError: true,
      );

      final result = await _api.login(LoginDto(usuario: usuario, senha: senha));

      if (result.token.isEmpty) {
        state = state.copyWith(error: 'Token invalido recebido do servidor');
        return false;
      }

      await _tokenStorage.saveToken(result.token);

      state = state.copyWith(token: result.token, user: result.usuario);
      return true;
    } on DioException catch (e) {
      state = state.copyWith(error: _readApiError(e));
      return false;
    } on Exception catch (e) {
      state = state.copyWith(
        error: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> register(RegisterDto dto) async {
    try {
      state = state.copyWith(loading: true, clearError: true);
      await _api.register(dto);
      state = state.copyWith(loading: false);
      return true;
    } on DioException catch (e) {
      state = state.copyWith(loading: false, error: _readApiError(e));
      return false;
    } catch (_) {
      state = state.copyWith(loading: false, error: 'erro ao cadastrar');
      return false;
    }
  }

  Future<bool> update(RegisterDto dto) async {
    final token = state.token;
    final userId = state.user?.userId;
    if (token == null || userId == null || userId.isEmpty) {
      state = state.copyWith(error: 'sessao invalida para atualizar cadastro');
      return false;
    }

    try {
      state = state.copyWith(loading: true, clearError: true);
      await _api.update(userId: userId, dto: dto, token: token);
      state = state.copyWith(loading: false);
      return true;
    } on DioException catch (e) {
      state = state.copyWith(loading: false, error: _readApiError(e));
      return false;
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'erro ao atualizar cadastro',
      );
      return false;
    }
  }

  Future<bool> sendSmsCode(String celularDigits) async {
    try {
      await _api.sendSmsCode(celularDigits);
      return true;
    } catch (_) {
      state = state.copyWith(error: 'erro ao enviar SMS');
      return false;
    }
  }

  Future<bool> verifySmsCode({
    required String celularDigits,
    required String code,
  }) {
    return _api.verifySmsCode(celularDigits: celularDigits, code: code);
  }

  Future<void> logout() async {
    await _tokenStorage.clearToken();
    state = state.copyWith(
      clearSession: true,
      initialized: true,
      clearError: true,
    );
  }

  String _readApiError(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      return (data['message'] ??
              data['erro'] ??
              data['error'] ??
              'falha na operacao')
          .toString();
    }
    if (data is String && data.isNotEmpty) return data;
    return 'falha na operacao';
  }
}
