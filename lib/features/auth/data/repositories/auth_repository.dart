import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/utils/storage_helper.dart';
import 'package:gestari_client/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:gestari_client/features/auth/data/models/auth_model.dart';

class AuthRepository {
  final AuthRemoteDatasource datasource;

  AuthRepository(this.datasource);

  Future<void> login(String username, String password) async {
    final LoginResponse data = await datasource.login(username, password);

    // Simpan token
    await StorageHelper.saveToken(data.token);

    // Simpan data user
    await StorageHelper.saveUser(data.user.toJson());
  }
}

// Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authDatasourceProvider));
});