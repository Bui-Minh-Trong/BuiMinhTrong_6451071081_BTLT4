import 'package:flutter/material.dart';
import '../views/register_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 1',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const RegisterView(),
    );
  }
}