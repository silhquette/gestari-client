import 'package:flutter/material.dart';
import 'package:gestari_client/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestari_client/core/storage/hive_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Init Hive
  await HiveStorage.init();
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}