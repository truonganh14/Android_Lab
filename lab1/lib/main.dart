import 'package:flutter/material.dart';
import 'package:lab1/models/product.dart';

void main() {
  runApp(const Lab1App());
}

/// Demo UI Lab 1 – hiển thị danh sách sau các thao tác Product.
class Lab1App extends StatefulWidget {
  const Lab1App({super.key});

  @override
  State<Lab1App> createState() => _Lab1AppState();
}

class _Lab1AppState extends State<Lab1App> {
  String _searchQuery = '';

  void _refresh() => setState(() {});

  void _demoOperations() {
    // Factory từ JSON
    final fromJson = Product.fromJson({
      'id': 'P07',
      'name': 'Orange Juice',
      'image': 'assets/images/juice.jpg',
      'price': 5.5,
    });
    Product.add(fromJson);

    // Edit
    Product.edit(
      Product(
        id: 'P01',
        name: 'Fresh Tomatoes (Premium)',
        image: 'assets/images/tomato.jpg',
        price: 3.0,
      ),
    );

    // Search demo – không đổi UI, chỉ minh họa trong console
    debugPrint('Search tomato: ${Product.searchByName('tomato')}');
    debugPrint('Price 1-2: ${Product.searchByPriceRange(1, 2)}');
    debugPrint('Most expensive: ${Product.findMostExpensive()}');

    // Tăng giá 10% toàn bộ
    Product.increasePrice();
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final list = _searchQuery.isEmpty
        ? Product.getAll()
        : Product.searchByName(_searchQuery);

    return MaterialApp(
      title: 'Lab 1 – Product',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Lab 1 – Product Class'),
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _demoOperations,
          icon: const Icon(Icons.science),
          label: const Text('Demo add/edit/+10%'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search by name',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _searchQuery = v),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final p = list[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(p.id),
                    ),
                    title: Text(p.name),
                    subtitle: Text(p.image),
                    trailing: Text(
                      '\$${p.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
