import 'package:flutter/material.dart';
import 'package:gestari_client/features/auth/presentation/screens/login_screen.dart';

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
      home: LoginScreen(),
    );
  }
}