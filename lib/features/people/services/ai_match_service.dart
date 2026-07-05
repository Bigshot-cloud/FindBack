class AiMatchService {
  // Mock implementation for UI demonstration
  Future<List<Map<String, dynamic>>> getMatches(String personId) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {
        'missingName': 'Aarav Sharma',
        'foundName': 'Young boy found',
        'matchPercentage': 92,
      },
      {
        'missingName': 'Aarav Sharma',
        'foundName': 'Unknown boy',
        'matchPercentage': 78,
      },
    ];
  }
}
