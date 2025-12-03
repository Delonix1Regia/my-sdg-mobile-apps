class LogModel {
  final String command;
  final String speaker;
  final String status;
  final String timestamp;

  LogModel({
    required this.command,
    required this.speaker,
    required this.status,
    required this.timestamp,
  });

  factory LogModel.fromJson(Map<String, dynamic> json) {
    return LogModel(
      command: json['command'] ?? '-',
      speaker: json['speaker'] ?? '-',
      status: json['status'] ?? '-',
      timestamp: json['timestamp'] ?? '-',
    );
  }
}
