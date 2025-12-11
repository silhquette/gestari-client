import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/network/dio_client.dart';
import 'package:gestari_client/features/auth/data/models/auth_model.dart';

class AuthRemoteDatasource {
  final Dio dio;

  AuthRemoteDatasource(this.dio);

  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await dio.post(
        '/login',
        data: {'username': username, 'password': password},
      );

      return LoginResponse.fromJson(response.data['data']);
    } catch (e) {
      if (e is DioException && e.response != null) {
        final errorMessage = e.response?.data['message'] ?? 'Unexpected error.';
        throw errorMessage;
      } else {
        rethrow;
      }
    }
  }
}

// Provider
final authDatasourceProvider = Provider<AuthRemoteDatasource>((ref) {
  return AuthRemoteDatasource(ref.watch(dioProvider));
});