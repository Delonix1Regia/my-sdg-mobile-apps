import 'dart:io';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:app1/data/services/recorder_service.dart';
import 'package:app1/data/repositories/register_repository.dart';

class RegisterViewModel extends ChangeNotifier {
  final RecorderService _recorder = RecorderService();
  final RegisterRepository _repository = RegisterRepository();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();

  bool isRecording = false;
  bool isPlaying = false;
  String statusText = "Tekan tombol mic untuk mulai merekam...";
  int currentPhase = 0;

  final List<Map<String, dynamic>> phases = [
    {'label': 'Buka', 'count': 0, 'target': 5, 'files': <File>[]},
    {'label': 'Tutup', 'count': 0, 'target': 5, 'files': <File>[]},
    {'label': 'Filler', 'count': 0, 'target': 1, 'files': <File>[]},
  ];

  Future<void> init() async {
    await _recorder.init();
    await _player.openPlayer();
  }

  // cari nomor urut kosong untuk nama file
  int _nextIndexForPhase(String label, List<File> files, int target) {
    final usedIndexes =
        files.map((f) {
          final name = f.path.split('/').last;
          final regex = RegExp(r'(\d+)\.m4a$');
          final match = regex.firstMatch(name);
          return match != null ? int.tryParse(match.group(1)!) ?? 0 : 0;
        }).toList();

    for (int i = 1; i <= target; i++) {
      if (!usedIndexes.contains(i)) return i;
    }
    return target + 1;
  }

  void _updatePhase() {
    for (int i = 0; i < phases.length; i++) {
      if (phases[i]['count'] < phases[i]['target']) {
        currentPhase = i;
        return;
      }
    }
    currentPhase = phases.length - 1;
  }

  Future<void> toggleRecording() async {
    if (!isRecording) {
      statusText = "Merekam '${phases[currentPhase]['label']}'...";
      notifyListeners();

      final path = await _recorder.startRecording();
      if (path == null) return;

      isRecording = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 3));
      await _recorder.stopRecording();

      final phase = phases[currentPhase];
      final label = phase['label'] as String;
      final target = phase['target'] as int;
      final files = phase['files'] as List<File>;

      final nextIdx = _nextIndexForPhase(label, files, target);
      final file = File(path);

      if (await file.exists()) {
        final dir = file.parent;
        final newPath = "${dir.path}/${label.toLowerCase()}_$nextIdx.m4a";
        final renamed = await file.rename(newPath);

        files.add(renamed);
        files.sort((a, b) => a.path.compareTo(b.path));
        phase['count'] = files.length;

        _updatePhase();

        final allDone = phases.every((p) => p['count'] >= p['target']);
        if (allDone) {
          statusText = "🎉 Semua rekaman selesai. Silakan review lalu Submit.";
        } else {
          final nextLabel = phases[currentPhase]['label'];
          statusText =
              "Rekaman $label ke-$nextIdx disimpan. Lanjut ke '$nextLabel'.";
        }
      }

      isRecording = false;
      notifyListeners();
    } else {
      await _recorder.stopRecording();
      isRecording = false;
      notifyListeners();
    }
  }

  void deleteRecording(int phaseIndex, int fileIndex) async {
    final file = phases[phaseIndex]['files'][fileIndex] as File;
    if (await file.exists()) await file.delete();

    phases[phaseIndex]['files'].removeAt(fileIndex);
    phases[phaseIndex]['count']--;

    _updatePhase();

    statusText =
        "Rekaman dihapus. Sekarang aktif: ${phases[currentPhase]['label']}";
    notifyListeners();
  }

  Future<void> playRecording(File file) async {
    if (isPlaying) {
      await _player.stopPlayer();
      isPlaying = false;
    } else {
      await _player.startPlayer(fromURI: file.path);
      isPlaying = true;
      _player.onProgress?.listen((event) {
        if (event.position >= event.duration) {
          isPlaying = false;
          notifyListeners();
        }
      });
    }
    notifyListeners();
  }

  Future<void> submitAll(String username) async {
    statusText = "Mengunggah data ke server...";
    notifyListeners();

    try {
      for (final phase in phases) {
        final label = phase['label'];
        final files = phase['files'] as List<File>;
        for (final file in files) {
          await _repository.uploadSample(username, label, file);
        }
      }
      statusText = "Semua data suara berhasil dikirim!";
    } catch (e) {
      statusText = "Gagal kirim data: $e";
    }
    notifyListeners();
  }

  Future<void> refresh([BuildContext? context]) async {
    await Future.delayed(const Duration(milliseconds: 500));
    for (final p in phases) {
      p['count'] = 0;
      (p['files'] as List).clear();
    }

    currentPhase = 0;
    statusText = "Reset selesai!";
    notifyListeners();

    if (context != null) {
      showSnackbar(
        context: context,
        type: SnackbarType.info,
        message: "Statistik berhasil diperbarui!",
      );
    }
  }

  @override
  void dispose() {
    _player.closePlayer();
    _recorder.dispose();
    super.dispose();
  }
}
