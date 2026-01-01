import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/data/datasource/account_local_datasource.dart';
import 'package:gestari_client/features/home/data/datasource/account_remote_datasource.dart';
import 'package:gestari_client/features/home/data/models/account.dart';

class AccountRepository {
  final AccountRemoteDatasource remoteDatasource;
  final AccountLocalDatasource localDatasource;

  AccountRepository({
    required this.remoteDatasource,
    required this.localDatasource,
  });

  /// Get accounts with caching mechanism
  Future<AccountModel> getAccount({bool forceRefresh = false}) async {
    // If force refresh, directly hit the API
    if (forceRefresh) {
      return await _fetchFromRemote();
    }
    
    // Check cache first
    if (localDatasource.isCacheValid()) {
      final cachedAccounts = localDatasource.getCachedAccount();
      if (cachedAccounts != null) {
        return cachedAccounts;
      }
    }
    
    // Cache invalid or empty, fetch from API
    return await _fetchFromRemote();
  }
  
  Future<AccountModel> _fetchFromRemote() async {
    final account = await remoteDatasource.getAccount();
    
    await localDatasource.cacheAccount(account);
    
    return account;
  }
  
  Future<void> clearAccount() async {
    await localDatasource.clearAccount();
  }
}

// Provider
final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return AccountRepository(
    remoteDatasource: ref.watch(accountRemoteDatasourceProvider),
    localDatasource: ref.watch(accountLocalDatasourceProvider),
  );
});