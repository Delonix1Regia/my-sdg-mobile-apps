import 'dart:io';
import 'dart:convert';
import 'package:app1/data/models/voice_result_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class VoiceRepository {
  Future<VoiceResultModel?> sendAudio(File file) async {
    if (!file.existsSync()) {
      print("⚠️ File audio tidak ditemukan di path: ${file.path}");
      return null;
    }

    final apiUrl = Uri.parse("${dotenv.env['API_BASE_URL']}/predict/");
    print("🌐 Mengirim request ke: $apiUrl");

    try {
      var request = http.MultipartRequest('POST', apiUrl);
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          file.path,
          contentType: MediaType('audio', 'wav'),
        ),
      );

      final response = await request.send();
      final body = await response.stream.bytesToString();

      // 🪵 DEBUG LOG
      print("📩 STATUS CODE: ${response.statusCode}");
      print("📦 RESPONSE BODY:");
      print(body);
      print("────────────────────────────────────");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(body);
        return VoiceResultModel.fromBody(decoded);
      } else {
        print("❌ Gagal: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("💥 ERROR saat kirim audio: $e");
      return null;
    }
  }
}
