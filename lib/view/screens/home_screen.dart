import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import '../../viewmodel/home_viewmodel.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel()..initRecorder(),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: const AppbarGlobalWidget(
              title: "Smart Door Garage - Voice Control",
            ),
            body: RefreshIndicatorGlobalWidget(
              onRefresh: vm.refresh,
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
                          vm.statusText,
                          style: const TextStyle(fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),

                        // 🎤 MIC BUTTON
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: vm.isRecording ? 150 : 120,
                          height: vm.isRecording ? 150 : 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors:
                                  vm.isRecording
                                      ? [Colors.redAccent, Colors.red.shade300]
                                      : [
                                        Colors.grey.shade400,
                                        Colors.grey.shade300,
                                      ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow:
                                vm.isRecording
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
                            icon: Icon(vm.isRecording ? Icons.stop : Icons.mic),
                            onPressed: vm.toggleRecording,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // 📊 HASIL DETEKSI
                        if (vm.voiceResult != null)
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              vm.voiceResult.toString(),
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
        },
      ),
    );
  }
}
