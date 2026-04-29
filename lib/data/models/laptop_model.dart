class Laptop {
  final int id;
  final String name;
  final String brand;
  final String category;
  final String processor;
  final String ram;
  final String storage;
  final String display;
  final String battery;
  final String description;
  final int price;
  final double rating;
  final int stock;
  final String createdAt;

  Laptop({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.processor,
    required this.ram,
    required this.storage,
    required this.display,
    required this.battery,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.createdAt,
  });

  factory Laptop.fromJson(Map<String, dynamic> json) {
    return Laptop(
      id: json['id'] ?? 0,
      name: json['name'] ?? json['title'] ?? 'Laptop Produktif',
      brand: json['brand'] ?? 'Delcom',
      category: json['category'] ?? json['segment'] ?? 'Ultrabook',
      processor: json['processor'] ?? 'Intel Core i5',
      ram: json['ram'] ?? '16 GB',
      storage: json['storage'] ?? '512 GB SSD',
      display: json['display'] ?? json['screen'] ?? '14 inci FHD',
      battery: json['battery'] ?? 'Hingga 10 jam',
      description:
          json['description'] ??
          'Laptop serbaguna untuk kerja, belajar, dan kebutuhan harian.',
      price: _toInt(json['price'], fallback: 9999000),
      rating: _toDouble(json['rating'], fallback: 4.7),
      stock: _toInt(json['stock'], fallback: 12),
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }

  static int _toInt(dynamic value, {required int fallback}) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static double _toDouble(dynamic value, {required double fallback}) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
