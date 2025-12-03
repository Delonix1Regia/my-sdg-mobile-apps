import 'dart:convert';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:app1/view/widgets/appbar_global_widget.dart';

@RoutePage()
class LogDetailScreen extends StatelessWidget {
  final Map<String, dynamic> logData;

  const LogDetailScreen({required this.logData});

  String prettyJson(String? data) {
    if (data == null || data.isEmpty) return '-';
    try {
      final jsonObj = jsonDecode(data);
      return const JsonEncoder.withIndent('  ').convert(jsonObj);
    } catch (_) {
      return data;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isSuccess = logData["decision"] == 1;
    final bool isMe = logData["is_me"] == 1;

    return Scaffold(
      appBar: const AppbarGlobalWidget(title: "Detail Log"),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Header
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: isSuccess ? Colors.green : Colors.red,
                  child: Icon(
                    isSuccess ? Icons.check : Icons.close,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "${(logData["command"] ?? "-").toString().toUpperCase()} (${isMe ? "Me" : "NotMe"})",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 🕒 Timestamp
            Text(
              "🕒 ${logData["created_at"] ?? "-"}",
              style: const TextStyle(color: Colors.grey),
            ),
            const Divider(height: 30),

            // 📊 Basic Info
            _infoTile("Correlation ID", logData["corr_id"]),
            _infoTile("Timestamp", logData["ts"]),
            _infoTile("Is Me", logData["is_me"] == 1 ? "Yes" : "No"),
            _infoTile("Command", logData["command"]),
            _infoTile("Decision", logData["decision"] == 1 ? "True" : "False"),
            const Divider(height: 30),

            // 🧠 Regex Info
            const Text(
              "🧩 Regex Text",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              logData["regex_text"] ?? "-",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 10),

            const Text(
              "🔍 Regex Matches",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(prettyJson(logData["regex_matches"]?.toString())),
            const Divider(height: 30),

            // 🎯 Speaker Probability
            const Text(
              "📈 Speaker Probability",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(prettyJson(logData["proba_speaker"]?.toString())),
            const Divider(height: 30),

            // 📡 MQTT
            _infoTile("MQTT Sent", logData["mqtt_sent"] == 1 ? "Yes" : "No"),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text("$label:")),
          Expanded(
            child: Text(
              value?.toString() ?? "-",
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
