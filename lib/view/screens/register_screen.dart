import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isRecording = false;
  String _statusText = "Tekan tombol mic untuk mulai merekam...";
  int _currentPhase = 0;

  final List<Map<String, dynamic>> _phases = [
    {'label': 'Buka', 'count': 0, 'target': 5},
    {'label': 'Tutup', 'count': 0, 'target': 5},
    {'label': 'Filler', 'count': 0, 'target': 1},
  ];

  List<String> _logs = [];

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        for (var phase in _phases) {
          phase['count'] = 0;
        }
        _currentPhase = 0;
        _logs.clear();
        _isRecording = false;
        _statusText =
            "🔄 Data telah direset. Tekan tombol mic untuk mulai merekam...";
      });

      showSnackbar(
        context: context,
        type: SnackbarType.info,
        message: "Semua data berhasil diperbarui!",
      );
    }
  }

  void _toggleRecording() async {
    setState(() {
      _isRecording = !_isRecording;
      _statusText =
          _isRecording
              ? "🎙️ Sedang merekam kata '${_phases[_currentPhase]['label']}'..."
              : "Memproses hasil rekaman...";
    });

    if (_isRecording) return;

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _phases[_currentPhase]['count']++;

      _logs.add(
        "Sample ${_phases[_currentPhase]['count']}/${_phases[_currentPhase]['target']} "
        "(${_phases[_currentPhase]['label']}) tersimpan",
      );

      if (_phases[_currentPhase]['count'] >= _phases[_currentPhase]['target']) {
        if (_currentPhase < _phases.length - 1) {
          _currentPhase++;
          _statusText =
              "Lanjutkan dengan kata '${_phases[_currentPhase]['label']}' (${_phases[_currentPhase]['target']}x)";
        } else {
          _statusText =
              "🎉 Semua sampel suara telah direkam. Registrasi selesai!";
        }
      } else {
        _statusText =
            "Siap merekam '${_phases[_currentPhase]['label']}' berikutnya...";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentLabel = _phases[_currentPhase]['label'];
    final currentCount = _phases[_currentPhase]['count'];
    final targetCount = _phases[_currentPhase]['target'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AppbarGlobalWidget(
        title: "Smart Door Garage - User Registration",
      ),
      body: RefreshIndicatorGlobalWidget(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // 🧭 STATUS
                Text(
                  _statusText,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _isRecording ? 150 : 120,
                  height: _isRecording ? 150 : 120,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors:
                          _isRecording
                              ? [Colors.redAccent, Colors.red.shade300]
                              : [Colors.grey.shade400, Colors.grey.shade300],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow:
                        _isRecording
                            ? [
                              const BoxShadow(
                                color: Colors.redAccent,
                                blurRadius: 25,
                                spreadRadius: 5,
                              ),
                            ]
                            : [],
                  ),
                  child: IconButton(
                    iconSize: 60,
                    color: Colors.white,
                    icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                    onPressed: _toggleRecording,
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  "Progress: $currentLabel ($currentCount / $targetCount)",
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),

                const SizedBox(height: 20),
                const Divider(),

                Column(
                  children:
                      _logs
                          .map(
                            (log) => Container(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade300,
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  log,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
