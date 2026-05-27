import 'package:flutter_test/flutter_test.dart';
import 'package:lab1/models/product.dart';

void main() {
  setUp(() {
    Product.products = [
      Product(
        id: 'T1',
        name: 'Test Apple',
        image: 'a.jpg',
        price: 10,
      ),
      Product(
        id: 'T2',
        name: 'Test Banana',
        image: 'b.jpg',
        price: 20,
      ),
    ];
  });

  test('fromJson creates product', () {
    final p = Product.fromJson({
      'id': 'X1',
      'name': 'Juice',
      'image': 'j.jpg',
      'price': 5,
    });
    expect(p.id, 'X1');
    expect(p.price, 5.0);
  });

  test('add and findById', () {
    final ok = Product.add(
      Product(id: 'T3', name: 'Milk', image: 'm.jpg', price: 3),
    );
    expect(ok, true);
    expect(Product.findById('T3')?.name, 'Milk');
  });

  test('edit updates product', () {
    Product.edit(
      Product(id: 'T1', name: 'Updated Apple', image: 'a.jpg', price: 12),
    );
    expect(Product.findById('T1')?.name, 'Updated Apple');
    expect(Product.findById('T1')?.price, 12);
  });

  test('searchByName and searchByPriceRange', () {
    expect(Product.searchByName('banana').length, 1);
    expect(Product.searchByPriceRange(15, 25).length, 1);
  });

  test('increasePrice raises all by 10%', () {
    Product.increasePrice();
    expect(Product.findById('T1')?.price, closeTo(11, 0.001));
    expect(Product.findById('T2')?.price, closeTo(22, 0.001));
  });

  test('findMostExpensive and findCheapest', () {
    expect(Product.findMostExpensive()?.id, 'T2');
    expect(Product.findCheapest()?.id, 'T1');
  });
}
