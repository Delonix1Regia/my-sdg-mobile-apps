import 'dart:convert';
import 'package:app1/data/models/analytics_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AnalyticsRepository {
  Future<AnalyticsModel> fetchAnalytics() async {
    final baseUrl = dotenv.env['API_BASE_URL'];
    if (baseUrl == null || baseUrl.isEmpty) {
      throw Exception("URL backend belum diset di .env");
    }

    final response = await http.get(Uri.parse("$baseUrl/analytics"));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return AnalyticsModel.fromJson(jsonData);
    } else {
      throw Exception(
        "Gagal memuat data (${response.statusCode}) dari server backend",
      );
    }
  }
}
