import 'package:flutter/material.dart';
import 'package:lab4/lab4_home_page.dart';
import 'package:lab4/lab4_theme.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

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
