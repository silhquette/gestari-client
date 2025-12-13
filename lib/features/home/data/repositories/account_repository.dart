import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/data/datasource/account_remote_datasource.dart';
import 'package:gestari_client/features/home/data/models/account.dart';

class AccountRepository {
  final AccountRemoteDatasource datasource;

  AccountRepository(this.datasource);

  Future<AccountModel> getAccount() async {
    return await datasource.getAccount();
  }
}

// Provider
final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return AccountRepository(ref.watch(accountDatasourceProvider));
});