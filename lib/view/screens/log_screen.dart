import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LogScreen extends StatefulWidget {
  const LogScreen({super.key});

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  final List<Map<String, String>> _logs = [
    {
      "speaker": "Me",
      "command": "Buka",
      "status": "Success",
      "timestamp": "2025-10-27 10:15:32",
    },
    {
      "speaker": "NotMe",
      "command": "Tutup",
      "status": "Rejected",
      "timestamp": "2025-10-27 10:20:45",
    },
    {
      "speaker": "Me",
      "command": "Buka",
      "status": "Success",
      "timestamp": "2025-10-27 12:05:18",
    },
  ];

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    showSnackbar(
      context: context,
      type: SnackbarType.info,
      message: "Log aktivitas berhasil diperbarui!",
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppbarGlobalWidget(
        title: 'Smart Door Garage - Activity Logs',
      ),
      backgroundColor: Colors.white,
      body: RefreshIndicatorGlobalWidget(
        onRefresh: _handleRefresh,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: _logs.length,
          itemBuilder: (context, index) {
            final log = _logs[index];
            final isSuccess = log["status"]!.contains("Success");

            return Card(
              color: Colors.white,
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isSuccess ? Colors.green : Colors.red,
                  child: Icon(
                    isSuccess ? Icons.check : Icons.close,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  "${log["command"]} - ${log["speaker"]}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(log["timestamp"] ?? ""),
                trailing: Text(
                  log["status"] ?? "",
                  style: TextStyle(
                    color: isSuccess ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
