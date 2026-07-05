import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/match_result.dart';
import '../repository/ai_repository.dart';

class AiMatchingService implements AiRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<MatchResult>> getMatchesForReport(String reportId) async {
    final snapshot = await _firestore
        .collection('matches')
        .where('sourceId', isEqualTo: reportId)
        .where('isDismissed', isEqualTo: false)
        .orderBy('confidenceScore', descending: true)
        .get();

    return snapshot.docs.map((doc) => MatchResult.fromMap(doc.data())).toList();
  }

  @override
  Future<void> saveMatchResult(MatchResult result) async {
    await _firestore.collection('matches').doc(result.id).set(result.toMap());
  }

  @override
  Future<void> dismissMatch(String matchId) async {
    await _firestore.collection('matches').doc(matchId).update({'isDismissed': true});
  }

  @override
  Stream<List<MatchResult>> watchMatchesForUser(String userId) {
    // In a real scenario, we'd query matches where the source report belongs to the user
    return _firestore
        .collection('matches')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MatchResult.fromMap(doc.data()))
            .toList());
  }

  // --- Matching Logic Foundation ---

  /// Compares two descriptions and returns a similarity score (0.0 to 1.0)
  double compareDescriptions(String desc1, String desc2) {
    final words1 = desc1.toLowerCase().split(RegExp(r'\W+')).toSet();
    final words2 = desc2.toLowerCase().split(RegExp(r'\W+')).toSet();
    
    if (words1.isEmpty || words2.isEmpty) return 0.0;
    
    final intersection = words1.intersection(words2);
    return intersection.length / (words1.length + words2.length - intersection.length);
  }

  /// Finds potential matches for a new report
  Future<void> findMatchesForReport(String reportId, String category, String description, String collection) async {
    // 1. Fetch potential candidates in the same category
    final candidates = await _firestore
        .collection(collection)
        .where('category', isEqualTo: category)
        .get();

    for (var doc in candidates.docs) {
      if (doc.id == reportId) continue;

      final data = doc.data();
      final candidateDesc = data['description'] ?? '';
      
      final score = compareDescriptions(description, candidateDesc);

      // If score is high enough, save as a match result
      if (score > 0.3) {
        final match = MatchResult(
          id: '${reportId}_${doc.id}',
          sourceId: reportId,
          candidateId: doc.id,
          confidenceScore: score,
          matchReasons: ['Matched category: $category', 'Similar description details'],
          timestamp: DateTime.now(),
        );
        await saveMatchResult(match);
      }
    }
  }
}
