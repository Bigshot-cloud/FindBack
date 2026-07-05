class MatchResult {
  final String id;
  final String sourceId; // The ID of the item/person the user reported
  final String candidateId; // The ID of the item/person that matched
  final double confidenceScore; // 0.0 to 1.0
  final List<String> matchReasons;
  final DateTime timestamp;
  final bool isDismissed;

  MatchResult({
    required this.id,
    required this.sourceId,
    required this.candidateId,
    required this.confidenceScore,
    required this.matchReasons,
    required this.timestamp,
    this.isDismissed = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sourceId': sourceId,
      'candidateId': candidateId,
      'confidenceScore': confidenceScore,
      'matchReasons': matchReasons,
      'timestamp': timestamp.toIso8601String(),
      'isDismissed': isDismissed,
    };
  }

  factory MatchResult.fromMap(Map<String, dynamic> map) {
    return MatchResult(
      id: map['id'] ?? '',
      sourceId: map['sourceId'] ?? '',
      candidateId: map['candidateId'] ?? '',
      confidenceScore: (map['confidenceScore'] ?? 0.0).toDouble(),
      matchReasons: List<String>.from(map['matchReasons'] ?? []),
      timestamp: DateTime.parse(map['timestamp'] ?? DateTime.now().toIso8601String()),
      isDismissed: map['isDismissed'] ?? false,
    );
  }
}
