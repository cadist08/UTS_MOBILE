import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(const BankZApp());
}

class BankZApp extends StatelessWidget {
  const BankZApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BankZ Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xfff2f4f8),
      ),
      home: const LoginPage(),
    );
  }
}
