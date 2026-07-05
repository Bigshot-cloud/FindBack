import '../models/match_result.dart';

abstract class AiRepository {
  Future<List<MatchResult>> getMatchesForReport(String reportId);
  Future<void> saveMatchResult(MatchResult result);
  Future<void> dismissMatch(String matchId);
  Stream<List<MatchResult>> watchMatchesForUser(String userId);
}
