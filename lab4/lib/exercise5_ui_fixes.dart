import 'package:flutter/material.dart';

/// Exercise 5: Sửa lỗi UI thường gặp (overflow, SafeArea, Expanded, ellipsis).
class Exercise5UiFixesPage extends StatelessWidget {
  const Exercise5UiFixesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 5 – Common UI Fixes')),
      // SafeArea – tránh notch/status bar che nội dung
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _fixCard(
              title: 'Fix 1: Row overflow → Expanded + ellipsis',
              child: Row(
                children: [
                  const Icon(Icons.shopping_bag),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Very long product name that would overflow without Expanded and overflow ellipsis',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Text('\$12.99'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _fixCard(
              title: 'Fix 2: Column in scroll → SingleChildScrollView / ListView',
              child: const Text(
                'Nội dung dài nằm trong ListView (màn hình này) để không bị '
                '“Bottom overflowed by XX pixels”.',
              ),
            ),
            const SizedBox(height: 12),
            _fixCard(
              title: 'Fix 3: SizedBox thay vì Container rỗng',
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.check, color: Colors.green),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Dùng const và SizedBox cho khoảng cách rõ ràng.'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _fixCard(
              title: 'Fix 4: Constrained image height',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/product.jpg',
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fixCard({required String title, required Widget child}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
