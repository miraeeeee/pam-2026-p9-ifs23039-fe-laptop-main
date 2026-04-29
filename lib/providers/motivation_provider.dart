import 'package:flutter/material.dart';

import '../data/models/motivation_model.dart';
import '../data/services/motivation_service.dart';

class MotivationProvider extends ChangeNotifier {
  final List<Motivation> motivations = [];

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchMotivations() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await MotivationService.getMotivations(page);
      final data = result["data"] as List<dynamic>;

      if (data.isEmpty) {
        hasMore = false;
      } else {
        motivations.addAll(
          data.map((item) => Motivation.fromJson(item)).toList(),
        );
        page++;
      }
    } catch (_) {
      if (motivations.isEmpty) {
        motivations.addAll(_dummyTips);
        hasMore = false;
      }
      errorMessage = "Menampilkan tips pembelian laptop contoh";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(String theme, int total) async {
    isGenerating = true;
    errorMessage = null;
    notifyListeners();

    try {
      await MotivationService.generateMotivation(theme, total);

      motivations.clear();
      page = 1;
      hasMore = true;

      await fetchMotivations();
    } catch (_) {
      motivations
        ..clear()
        ..addAll(_dummyTips);
      hasMore = false;
      errorMessage = "Tips pembelian laptop contoh berhasil ditampilkan";
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }

  static final List<Motivation> _dummyTips = [
    Motivation(
      id: 1,
      text:
          "Untuk kerja harian, prioritaskan RAM 16 GB, SSD minimal 512 GB, dan baterai yang tahan seharian.",
      createdAt: "2026-04-29T08:10:00Z",
    ),
    Motivation(
      id: 2,
      text:
          "Untuk desain dan editing, pilih layar OLED atau IPS dengan akurasi warna baik serta prosesor kelas performa.",
      createdAt: "2026-04-29T08:20:00Z",
    ),
    Motivation(
      id: 3,
      text:
          "Untuk pelajar, laptop ringan dengan garansi resmi dan keyboard nyaman lebih penting daripada spesifikasi berlebihan.",
      createdAt: "2026-04-29T08:30:00Z",
    ),
  ];
}
