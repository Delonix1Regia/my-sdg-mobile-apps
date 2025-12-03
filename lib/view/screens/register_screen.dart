import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import '../../viewmodel/register_viewmodel.dart';

@RoutePage()
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RegisterViewModel()..init(),
      child: Consumer<RegisterViewModel>(
        builder: (context, vm, _) {
          final current = vm.phases[vm.currentPhase];
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: const AppbarGlobalWidget(title: "User Voice Registration"),
            body: RefreshIndicatorGlobalWidget(
              onRefresh: () async {
                await vm.refresh();
                showSnackbar(
                  context: context,
                  type: SnackbarType.info,
                  message: "Statistik berhasil diperbarui!",
                );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      vm.statusText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 25),

                    // 🎙️ Mic Button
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

                    const SizedBox(height: 20),

                    // 🔄 Phase info
                    Text(
                      "Fase: ${current['label']} (${current['count']}/${current['target']})",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Divider(),

                    // 📋 Daftar file tiap phase
                    for (int i = 0; i < vm.phases.length; i++) ...[
                      Text(
                        "${vm.phases[i]['label']} (${vm.phases[i]['count']}/${vm.phases[i]['target']})",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (int j = 0; j < vm.phases[i]['files'].length; j++)
                        Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          elevation: 2,
                          child: ListTile(
                            leading: IconButton(
                              icon: Icon(
                                vm.isPlaying ? Icons.stop : Icons.play_arrow,
                                color: Colors.blueAccent,
                              ),
                              onPressed:
                                  () => vm.playRecording(
                                    vm.phases[i]['files'][j],
                                  ),
                            ),
                            title: Text(
                              vm.phases[i]['files'][j].path
                                  .split('/')
                                  .last
                                  .replaceAll('.m4a', ''),
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.redAccent,
                              ),
                              onPressed: () {
                                vm.deleteRecording(i, j);
                                showSnackbar(
                                  context: context,
                                  type: SnackbarType.warning,
                                  message: "Rekaman dihapus.",
                                );
                              },
                            ),
                          ),
                        ),
                      const Divider(),
                    ],

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      icon: const Icon(Icons.cloud_upload, color: Colors.white),
                      label: const Text(
                        "Submit",
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 7, 26, 60),
                        padding: const EdgeInsets.all(14),
                      ),
                      onPressed: () async {
                        await vm.submitAll("User");
                        showSnackbar(
                          context: context,
                          type: SnackbarType.success,
                          message: "Semua data suara berhasil dikirim!",
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
