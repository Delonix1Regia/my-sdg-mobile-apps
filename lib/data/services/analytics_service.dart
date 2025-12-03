import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AnalyticsService {
  static final String baseUrl = dotenv.env['API_BASE_URL'] ?? '';

  static Future<Map<String, dynamic>> getAnalytics() async {
    if (baseUrl.isEmpty) {
      throw Exception("❌ API_BASE_URL belum diset di file .env");
    }

    final response = await http.get(Uri.parse("$baseUrl/analytics"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal memuat data analytics: ${response.statusCode}");
    }
  }
}
