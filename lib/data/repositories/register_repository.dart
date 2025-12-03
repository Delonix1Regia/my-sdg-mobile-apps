import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class RegisterRepository {
  Future<void> uploadSample(String name, String label, File file) async {
    final apiUrl = Uri.parse("${dotenv.env['API_BASE_URL']}/register/");
    print("🌐 Upload ke $apiUrl | label=$label");

    var request = http.MultipartRequest('POST', apiUrl);
    request.fields['name'] = name;
    request.fields['label'] = label;
    request.files.add(
      await http.MultipartFile.fromPath(
        'voice',
        file.path,
        contentType: MediaType('audio', 'm4a'),
      ),
    );

    final response = await request.send();
    final body = await response.stream.bytesToString();

    print("📦 STATUS ${response.statusCode}");
    print("🪵 RESPONSE: $body");
    print("───────────────────────────────");

    if (response.statusCode != 200) {
      throw Exception("Upload gagal ($label): ${response.statusCode}");
    }
  }
}
