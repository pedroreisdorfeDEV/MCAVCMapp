import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mcavcmapp/features/auth/domain/entities/login_dto.dart';
import 'package:mcavcmapp/features/auth/domain/entities/usuario_logado_dto.dart';

import '../../../core/network/api_client.dart';
import 'register_dto.dart';
import 'package:http/http.dart' as http;

final authApiProvider = Provider<AuthApi>((ref) {
  return AuthApi(ref.read(dioProvider));
});

class AuthApi {
  AuthApi(this._dio);
  String routeApi = "http://10.0.0.63:7052/api";

  final Dio _dio;

  Future<UsuarioLogadoDto> login(LoginDto dto) async {
    final response = await http
        .post(
          Uri.parse('$routeApi/Auth/login'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(dto.toJson()),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final dynamic responseJson = json.decode(response.body);
      return UsuarioLogadoDto.fromJson(responseJson);
    } else {
      throw Exception('Erro: ${response.statusCode} - ${response.body}');
    }
  }

  Future<void> register(RegisterDto dto) async {
    await _dio.post('/api/Auth/register', data: dto.toJson());
  }

  Future<void> update({
    required String userId,
    required RegisterDto dto,
    required String token,
  }) async {
    await _dio.put(
      '/api/Auth/update',
      queryParameters: {'id': userId},
      data: dto.toJson(),
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<void> sendSmsCode(String celularDigits) async {
    await _dio.post('/api/Auth/send-cod-sms', data: {'Celular': celularDigits});
  }

  Future<bool> verifySmsCode({
    required String celularDigits,
    required String code,
  }) async {
    final response = await _dio.post(
      '/api/Auth/verify-cod',
      data: {'Celular': celularDigits, 'Code': code},
    );
    final data = response.data;
    if (data is bool) return data;
    if (data is Map<String, dynamic>) {
      if (data['sucesso'] is bool) return data['sucesso'] as bool;
      if (data['success'] is bool) return data['success'] as bool;
      if (data['isValid'] is bool) return data['isValid'] as bool;
    }
    return false;
  }
}
