import 'package:flutter/material.dart';
import '../views/personal_info_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 2 - Form Thông Tin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)), // Màu xanh lá đậm giống thiết kế
        useMaterial3: true,
      ),
      home: const PersonalInfoView(),
    );
  }
}