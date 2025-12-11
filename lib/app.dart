import 'package:flutter/material.dart';
import 'package:gestari_client/auth/pages/login.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestari Client',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A93D5)),
        fontFamily: 'DMSans',
      ),
      home: const LoginPage(),
    );
  }
}