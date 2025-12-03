import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/log_viewmodel.dart';

@RoutePage()
class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LogViewModel()..fetchLogs(),
      child: Consumer<LogViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: const AppbarGlobalWidget(
              title: 'Smart Door Garage - Activity Logs',
            ),
            backgroundColor: Colors.white,
            body: RefreshIndicatorGlobalWidget(
              onRefresh: () async {
                await vm.refreshLogs();
                showSnackbar(
                  context: context,
                  type: SnackbarType.info,
                  message: "Log aktivitas berhasil diperbarui!",
                );
              },
              child:
                  vm.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : vm.errorMessage != null
                      ? Center(child: Text(vm.errorMessage!))
                      : vm.logs.isEmpty
                      ? const Center(child: Text("Belum ada log aktivitas."))
                      : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        itemCount: vm.logs.length,
                        itemBuilder: (context, index) {
                          final log = vm.logs[index];
                          final isSuccess = log.status == "Success";

                          return Card(
                            color: Colors.white,
                            elevation: 2,
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                // context.pushRoute(LogDetailRoute(logData: log));
                              },
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    7,
                                    26,
                                    60,
                                  ),
                                  child: Icon(
                                    isSuccess ? Icons.check : Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                                title: Text(
                                  "${log.command} - ${log.speaker}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(log.timestamp),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          );
        },
      ),
    );
  }
}
