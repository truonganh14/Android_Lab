import 'package:flutter/material.dart';

/// Exercise 1: Text, Image, Icon, Card, ListTile.
class Exercise1CoreWidgetsPage extends StatelessWidget {
  const Exercise1CoreWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 1 – Core Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Text – hiển thị chữ với style khác nhau
          const Text(
            'Core Widgets Demo',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Subtitle with theme body style',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),

          // Card chứa Image + Icon + Text
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.eco, color: Colors.green, size: 28),
                      SizedBox(width: 8),
                      Text('Fresh Food Product'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Image – ảnh từ assets
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/product.jpg',
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Rau củ tươi sạch, giao trong ngày.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ListTile – dòng danh sách chuẩn Material
          const Text('ListTile examples', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.local_grocery_store),
                  title: const Text('Vegetables'),
                  subtitle: const Text('Tomato, lettuce, carrot'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.apple),
                  title: const Text('Fruits'),
                  subtitle: const Text('Apple, banana, orange'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
