import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/network/dio_client.dart';
import 'package:gestari_client/features/home/data/models/account.dart';

class AccountRemoteDatasource {
  final Dio dio;

  AccountRemoteDatasource(this.dio);

  Future<AccountModel> getAccount() async {
    try {
      final response = await dio.get('/accounts');

      if (response.data['data']?.length == 0) {
        throw 'Account data not found.';
      } else {
        return AccountModel.fromJson(response.data['data'][0]);
      }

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
final accountRemoteDatasourceProvider = Provider<AccountRemoteDatasource>((ref) {
  return AccountRemoteDatasource(ref.watch(dioProvider));
});