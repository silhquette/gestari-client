// core/storage/hive_storage.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/features/home/data/models/account.dart';
import 'package:gestari_client/features/home/data/models/transaction.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:gestari_client/core/constant/hive_constant.dart';

class HiveStorage {
  static Future<void> init() async {
    // Init Hive
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(AccountModelAdapter());
    Hive.registerAdapter(TransactionModelAdapter());
    
    // Open required boxes
    await Hive.openBox<AccountModel>(HiveConstant.accountBoxName);
  }
  
  static Box<AccountModel> getAccountBox() => Hive.box<AccountModel>(HiveConstant.accountBoxName);
  
  static Future<void> clearAll() async {
    await Hive.deleteFromDisk();
  }
}

// Provider
final accountBoxProvider = Provider<Box<AccountModel>>((ref) {
  return HiveStorage.getAccountBox();
});