import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import 'auth_storage.dart';

class LaptopService {
  static Future<Map<String, dynamic>> getLaptops(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.laptops}?page=$page&per_page=10"),
      headers: AuthStorage.authHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Failed to load laptops");
  }

  static Future<void> generateLaptops(int total, {String? category}) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generateLaptop),
      headers: {
        "Content-Type": "application/json",
        ...AuthStorage.authHeaders(),
      },
      body: jsonEncode({
        "total": total,
        if (category != null && category.trim().isNotEmpty)
          "category": category.trim(),
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to generate laptops");
    }
  }
}
