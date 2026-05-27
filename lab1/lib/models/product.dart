/// Lab 1 – Lớp Product và quản lý danh sách sản phẩm tĩnh.
class Product {
  final String id;
  final String name;
  final String image;
  double price;

  /// Phương thức khởi tạo.
  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  /// Factory map JSON → Product.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image': image,
        'price': price,
      };

  Product copyWith({
    String? id,
    String? name,
    String? image,
    double? price,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
    );
  }

  @override
  String toString() =>
      'Product(id: $id, name: $name, image: $image, price: $price)';

  /// Danh sách tĩnh – giá trị mặc định.
  static List<Product> products = [
    Product(
      id: 'P01',
      name: 'Fresh Tomatoes',
      image: 'assets/images/tomato.jpg',
      price: 2.5,
    ),
    Product(
      id: 'P02',
      name: 'Organic Lettuce',
      image: 'assets/images/lettuce.jpg',
      price: 1.8,
    ),
    Product(
      id: 'P03',
      name: 'Carrots',
      image: 'assets/images/carrot.jpg',
      price: 1.2,
    ),
    Product(
      id: 'P04',
      name: 'Green Apple',
      image: 'assets/images/apple.jpg',
      price: 3.0,
    ),
    Product(
      id: 'P05',
      name: 'Banana',
      image: 'assets/images/banana.jpg',
      price: 1.5,
    ),
    Product(
      id: 'P06',
      name: 'Fresh Milk',
      image: 'assets/images/milk.jpg',
      price: 4.0,
    ),
  ];

  // ——— CRUD & tìm kiếm trên danh sách tĩnh ———

  /// Thêm sản phẩm (không trùng id).
  static bool add(Product product) {
    if (findById(product.id) != null) return false;
    products.add(product);
    return true;
  }

  /// Sửa sản phẩm theo id.
  static bool edit(Product product) {
    final index = products.indexWhere((p) => p.id == product.id);
    if (index < 0) return false;
    products[index] = product;
    return true;
  }

  /// Xóa theo id.
  static bool remove(String id) {
    final lengthBefore = products.length;
    products.removeWhere((p) => p.id == id);
    return products.length < lengthBefore;
  }

  /// Tìm theo id.
  static Product? findById(String id) {
    for (final p in products) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Tìm theo tên (không phân biệt hoa thường, chứa chuỗi).
  static List<Product> searchByName(String keyword) {
    final q = keyword.trim().toLowerCase();
    if (q.isEmpty) return List<Product>.from(products);
    return products
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }

  /// Tìm theo khoảng giá [min, max].
  static List<Product> searchByPriceRange(double min, double max) {
    return products.where((p) => p.price >= min && p.price <= max).toList();
  }

  /// Tìm sản phẩm có giá cao nhất.
  static Product? findMostExpensive() {
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.price >= b.price ? a : b);
  }

  /// Tìm sản phẩm có giá thấp nhất.
  static Product? findCheapest() {
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.price <= b.price ? a : b);
  }

  /// Tăng giá mỗi sản phẩm 10% (declarative map).
  static void increasePrice() {
    products = products
        .map((p) => p.copyWith(price: p.price * 1.1))
        .toList();
  }

  /// Lấy bản sao danh sách (tránh sửa trực tiếp từ ngoài).
  static List<Product> getAll() => List<Product>.from(products);
}
