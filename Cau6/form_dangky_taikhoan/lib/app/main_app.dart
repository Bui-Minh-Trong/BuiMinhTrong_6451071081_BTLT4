import 'package:flutter/material.dart';
import '../views/advanced_register_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 6 - Đăng ký Nâng cao',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF386A6F)),
        useMaterial3: true,
      ),
      home: const AdvancedRegisterView(),
    );
  }
}