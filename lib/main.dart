import 'package:flutter/material.dart';
import 'package:gestari_client/auth/pages/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A93D5)),
        fontFamily: 'DMSans',
      ),
      home: const LoginPage(),
    );
  }
}