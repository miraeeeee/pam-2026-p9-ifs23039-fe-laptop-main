import 'package:flutter/material.dart';

import '../data/models/laptop_model.dart';
import '../data/services/laptop_service.dart';

class LaptopProvider extends ChangeNotifier {
  final List<Laptop> laptops = [];

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchLaptops() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await LaptopService.getLaptops(page);
      final data = result["data"] as List<dynamic>;

      if (data.isEmpty) {
        hasMore = false;
      } else {
        laptops.addAll(data.map((item) => Laptop.fromJson(item)).toList());
        page++;
      }
    } catch (_) {
      if (laptops.isEmpty) {
        laptops.addAll(_dummyLaptops);
        hasMore = false;
      }
      errorMessage = "Menampilkan katalog laptop contoh";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(int total, {String? category}) async {
    isGenerating = true;
    errorMessage = null;
    notifyListeners();

    try {
      await LaptopService.generateLaptops(total, category: category);

      laptops.clear();
      page = 1;
      hasMore = true;

      await fetchLaptops();
    } catch (_) {
      _prependGeneratedLaptops(total, category: category);
      errorMessage = "Katalog laptop contoh berhasil ditambahkan";
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }

  void _prependGeneratedLaptops(int total, {String? category}) {
    final requestedCategory = category?.trim();
    final selectedCategory =
        requestedCategory == null || requestedCategory.isEmpty
        ? 'Produktivitas'
        : requestedCategory;

    final generated = List.generate(total, (index) {
      final source = _dummyLaptops[index % _dummyLaptops.length];
      return Laptop(
        id: DateTime.now().millisecondsSinceEpoch + index,
        name: '${source.brand} $selectedCategory ${index + 1}',
        brand: source.brand,
        category: selectedCategory,
        processor: source.processor,
        ram: source.ram,
        storage: source.storage,
        display: source.display,
        battery: source.battery,
        description: source.description,
        price: source.price,
        rating: source.rating,
        stock: source.stock,
        createdAt: DateTime.now().toIso8601String(),
      );
    });

    laptops
      ..clear()
      ..addAll(generated)
      ..addAll(_dummyLaptops);
    page = 1;
    hasMore = false;
  }

  static final List<Laptop> _dummyLaptops = [
    Laptop(
      id: 1,
      name: 'Lenovo IdeaPad Slim 5',
      brand: 'Lenovo',
      category: 'Produktivitas',
      processor: 'AMD Ryzen 7 8845HS',
      ram: '16 GB LPDDR5x',
      storage: '1 TB SSD',
      display: '14 inci OLED 2.8K',
      battery: 'Hingga 12 jam',
      description:
          'Laptop tipis untuk kerja mobile, multitasking, dan presentasi harian.',
      price: 13999000,
      rating: 4.8,
      stock: 18,
      createdAt: '2026-04-29T08:00:00Z',
    ),
    Laptop(
      id: 2,
      name: 'ASUS Vivobook 14',
      brand: 'ASUS',
      category: 'Pelajar',
      processor: 'Intel Core i5-13420H',
      ram: '16 GB DDR4',
      storage: '512 GB SSD',
      display: '14 inci FHD IPS',
      battery: 'Hingga 9 jam',
      description:
          'Pilihan seimbang untuk kuliah, meeting online, dan pekerjaan dokumen.',
      price: 8999000,
      rating: 4.6,
      stock: 24,
      createdAt: '2026-04-28T11:30:00Z',
    ),
    Laptop(
      id: 3,
      name: 'HP Pavilion Plus',
      brand: 'HP',
      category: 'Desain',
      processor: 'Intel Core Ultra 5',
      ram: '16 GB LPDDR5',
      storage: '1 TB SSD',
      display: '14 inci OLED 120Hz',
      battery: 'Hingga 10 jam',
      description:
          'Layar tajam dan performa stabil untuk desain visual serta editing ringan.',
      price: 15499000,
      rating: 4.7,
      stock: 10,
      createdAt: '2026-04-27T09:15:00Z',
    ),
    Laptop(
      id: 4,
      name: 'Acer Aspire 7',
      brand: 'Acer',
      category: 'Performa',
      processor: 'AMD Ryzen 5 7535HS',
      ram: '16 GB DDR5',
      storage: '512 GB SSD',
      display: '15.6 inci FHD 144Hz',
      battery: 'Hingga 8 jam',
      description:
          'Performa kuat untuk coding, rendering ringan, dan pekerjaan berat harian.',
      price: 11299000,
      rating: 4.5,
      stock: 15,
      createdAt: '2026-04-26T14:45:00Z',
    ),
    Laptop(
      id: 5,
      name: 'MacBook Air 13 M3',
      brand: 'Apple',
      category: 'Premium',
      processor: 'Apple M3',
      ram: '16 GB unified memory',
      storage: '512 GB SSD',
      display: '13.6 inci Liquid Retina',
      battery: 'Hingga 18 jam',
      description:
          'Laptop premium yang ringan, senyap, dan efisien untuk kerja profesional.',
      price: 21999000,
      rating: 4.9,
      stock: 7,
      createdAt: '2026-04-25T16:20:00Z',
    ),
  ];
}
