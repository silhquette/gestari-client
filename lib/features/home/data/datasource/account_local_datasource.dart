import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/constant/hive_constant.dart';
import 'package:gestari_client/core/storage/hive_storage.dart';
import 'package:gestari_client/features/home/data/models/account.dart';
import 'package:hive/hive.dart';

class AccountLocalDatasource {
  final Box<AccountModel> accountBox;

  AccountLocalDatasource(this.accountBox);
  
  AccountModel? getCachedAccount() {
    if (accountBox.isEmpty) {
      return null;
    } else {
      return accountBox.getAt(0);
    }
  }
  
  Future<void> cacheAccount(AccountModel account) async {
    await accountBox.clear();
    await accountBox.add(account);
  }

  Future<void> clearAccount() => accountBox.clear();

  bool isCacheValid() {
    final cachedAccount = getCachedAccount();
    if (cachedAccount == null || cachedAccount.fetchedAt == null) {
      return false;
    }
    
    final now = DateTime.now();
    final fetchedAt = cachedAccount.fetchedAt!;
    final difference = now.difference(fetchedAt);
    
    return difference < HiveConstant.cacheValidity;
  }
}

// Provider
final accountLocalDatasourceProvider = Provider<AccountLocalDatasource>((ref) {
  return AccountLocalDatasource(ref.watch(accountBoxProvider));
});