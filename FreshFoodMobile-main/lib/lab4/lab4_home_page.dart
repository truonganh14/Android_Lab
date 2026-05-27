import 'package:flutter/material.dart';
import 'package:exam/lab4/exercise1_core_widgets.dart';
import 'package:exam/lab4/exercise2_input_controls.dart';
import 'package:exam/lab4/exercise3_layout.dart';
import 'package:exam/lab4/exercise4_scaffold_theme.dart';
import 'package:exam/lab4/exercise5_ui_fixes.dart';

/// Màn hình chính Lab 4 – danh sách 5 bài tập (theo mockup đề bài).
class Lab4HomePage extends StatelessWidget {
  const Lab4HomePage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Danh sách bài tập: tiêu đề + màn hình tương ứng
    final exercises = <({String title, Widget page})>[
      (
        title: 'Exercise 1 – Core Widgets Demo',
        page: const Exercise1CoreWidgetsPage(),
      ),
      (
        title: 'Exercise 2 – Input Controls Demo',
        page: const Exercise2InputControlsPage(),
      ),
      (
        title: 'Exercise 3 – Layout Demo',
        page: const Exercise3LayoutPage(),
      ),
      (
        title: 'Exercise 4 – App Structure & Theme',
        page: const Exercise4ScaffoldThemePage(),
      ),
      (
        title: 'Exercise 5 – Common UI Fixes',
        page: const Exercise5UiFixesPage(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = exercises[index];
          return Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
            child: ListTile(
              title: Text(
                item.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, item.page),
            ),
          );
        },
      ),
    );
  }
}
