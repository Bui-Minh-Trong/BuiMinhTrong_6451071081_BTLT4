import 'package:flutter/material.dart';
import '../views/styled_profile_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 7 - Profile Styling',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B4B4D)),
        useMaterial3: true,
      ),
      home: const StyledProfileView(),
    );
  }
}