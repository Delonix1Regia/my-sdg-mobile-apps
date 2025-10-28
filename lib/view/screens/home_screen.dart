import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isRecording = false;
  String _statusText = "Tekan tombol mic untuk mulai merekam...";
  String? _voiceResult;

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted && !_isRecording) {
      setState(() {
        _statusText =
            "🔄 Data telah direset. Tekan tombol mic untuk mulai merekam...";
        _voiceResult = null;
      });
    }

    showSnackbar(
      context: context,
      type: SnackbarType.info,
      message: "Semua data berhasil diperbarui!",
    );
  }

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
      _statusText =
          _isRecording ? "🎙️ Sedang merekam..." : "Rekaman selesai ✅";
    });

    if (!_isRecording) {
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _voiceResult = 'Speaker detected: "Me"\nCommand detected: "Buka"';
        });
      });
    } else {
      setState(() {
        _voiceResult = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AppbarGlobalWidget(
        title: "Smart Door Garage - Voice Control",
      ),
      body: RefreshIndicatorGlobalWidget(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 150),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _statusText,
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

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

                  const SizedBox(height: 40),

                  // 📊 HASIL DETEKSI
                  if (_voiceResult != null)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _voiceResult!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
