import 'dart:io';
import 'package:app1/data/models/voice_result_model.dart';
import 'package:app1/data/repositories/voice_repository.dart';
import 'package:app1/data/services/recorder_service.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final RecorderService _recorderService = RecorderService();
  final VoiceRepository _voiceRepository = VoiceRepository();

  bool isRecording = false;
  String statusText = "Tekan tombol mic untuk mulai merekam...";
  VoiceResultModel? voiceResult;

  Future<void> initRecorder() async {
    await _recorderService.init();
  }

  Future<void> toggleRecording() async {
    if (!isRecording) {
      isRecording = true;
      statusText = "🎙️ Sedang merekam selama 5 detik...";
      notifyListeners();

      final path = await _recorderService.startRecording();
      if (path == null) {
        isRecording = false;
        statusText = "Gagal memulai perekaman.";
        notifyListeners();
        return;
      }

      // ⏳ WAJIB! Tunggu 5 detik sebelum stop
      await Future.delayed(const Duration(seconds: 5));

      await _recorderService.stopRecording();

      statusText = "Rekaman selesai, mengirim ke server...";
      isRecording = false;
      notifyListeners();

      await sendToServer(File(path));
    }
  }

  Future<void> sendToServer(File file) async {
    try {
      print("🎧 AUDIO PATH: ${file.path}");
      print("📏 AUDIO SIZE: ${file.lengthSync()} bytes");

      final result = await _voiceRepository.sendAudio(file);
      if (result != null) {
        voiceResult = result;
        statusText = "Prediksi berhasil!";
      }
    } catch (e) {
      statusText = "❌ Gagal mengirim ke server: $e";
    } finally {
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await Future.delayed(const Duration(seconds: 1));
    voiceResult = null;
    statusText =
        "🔄 Data telah direset. Tekan tombol mic untuk mulai merekam...";
    notifyListeners();
  }

  @override
  void dispose() {
    _recorderService.dispose();
    super.dispose();
  }
}
