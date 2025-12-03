class AnalyticsModel {
  final Map<String, dynamic> commandStats;
  final Map<String, dynamic> speakerStats;

  AnalyticsModel({required this.commandStats, required this.speakerStats});

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      commandStats: Map<String, dynamic>.from(json['command_stats'] ?? {}),
      speakerStats: Map<String, dynamic>.from(json['speaker_stats'] ?? {}),
    );
  }

  double get buka => (commandStats['buka'] ?? 0).toDouble();
  double get tutup => (commandStats['tutup'] ?? 0).toDouble();
  double get me => (speakerStats['me'] ?? 0).toDouble();
  double get notMe => (speakerStats['not_me'] ?? 0).toDouble();
}
