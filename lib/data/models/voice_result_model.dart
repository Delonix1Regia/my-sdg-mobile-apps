class VoiceResultModel {
  final bool isMe;
  final String command;
  final bool decision;
  final String text;

  VoiceResultModel({
    required this.isMe,
    required this.command,
    required this.decision,
    required this.text,
  });

  factory VoiceResultModel.fromBody(Map<String, dynamic> body) {
    final json = body['prediction'] ?? {};

    return VoiceResultModel(
      isMe: json['isMe'] ?? false,
      command: json['command'] ?? '-',
      decision: json['decision'] ?? false,
      text: json['regex_info']?['text'] ?? '-',
    );
  }

  @override
  String toString() {
    final speaker = isMe ? 'Me' : 'NotMe';
    final status = decision ? '✅ Benar' : '❌ Salah';
    return "Speaker: $speaker\nCommand: $command\nText: $text\nDecision: $status";
  }
}
