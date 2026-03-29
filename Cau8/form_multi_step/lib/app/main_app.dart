import 'package:flutter/material.dart';
import '../views/multi_step_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 8 - Multi Step Form',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E2A68)),
        useMaterial3: true,
      ),
      home: const MultiStepView(),
    );
  }
}