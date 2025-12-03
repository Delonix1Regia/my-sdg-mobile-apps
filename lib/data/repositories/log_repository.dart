import 'dart:convert';
import 'package:app1/data/models/log_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class LogRepository {
  Future<List<LogModel>> fetchLogs() async {
    final apiUrl = Uri.parse("${dotenv.env['API_BASE_URL']}/logs/");
    final response = await http.get(apiUrl);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final List data = jsonData['data'] ?? [];

      return data.map((item) => LogModel.fromJson(item)).toList();
    } else {
      throw Exception("Gagal memuat log (${response.statusCode})");
    }
  }
}
