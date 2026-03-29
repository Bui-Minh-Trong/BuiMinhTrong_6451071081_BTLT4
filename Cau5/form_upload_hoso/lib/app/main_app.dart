import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../views/upload_cv_view.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài 5 - Upload Hồ sơ',
      theme: ThemeData(
        colorScheme:  ColorScheme.fromSeed(seedColor: const Color(0xFF1F4E5B)),
        useMaterial3: true,
      ),
      home: const UploadCvView(),
    );
  }
}
