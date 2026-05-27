import 'package:flutter/material.dart';
import 'package:exam/lab4/lab4_home_page.dart';
import 'package:exam/lab4/lab4_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 4 – Flutter UI Fundamentals',
      theme: buildLab4Theme(),
      debugShowCheckedModeBanner: false,
      home: const Lab4HomePage(),
    );
  }
}
