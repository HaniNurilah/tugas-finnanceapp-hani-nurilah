import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const FinanceMateApp());
}

class FinanceMateApp extends StatelessWidget {
  const FinanceMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance Mate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF7B2FF7), // Warna ungu modern
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Poppins'),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class TransactionModel {
  final String title;
  final String amount;
  final String category;

  TransactionModel(this.title, this.amount, this.category);
}
