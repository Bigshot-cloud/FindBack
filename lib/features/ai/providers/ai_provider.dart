import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/riverpod.dart';
import '../models/match_result.dart';
import '../services/ai_matching_service.dart';

final aiServiceProvider = Provider((ref) => AiMatchingService());

final reportMatchesProvider = FutureProvider.family<List<MatchResult>, String>((ref, reportId) async {
  return ref.watch(aiServiceProvider).getMatchesForReport(reportId);
});

final userMatchesStreamProvider = StreamProvider.family<List<MatchResult>, String>((ref, userId) {
  return ref.watch(aiServiceProvider).watchMatchesForUser(userId);
});

class AiMatchNotifier extends StateNotifier<AsyncValue<void>> {
  final AiMatchingService _service;
  AiMatchNotifier(this._service) : super(const AsyncValue.data(null));

  Future<void> triggerMatching(String reportId, String category, String description, String collection) async {
    state = const AsyncValue.loading();
    try {
      await _service.findMatchesForReport(reportId, category, description, collection);
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> dismissMatch(String matchId) async {
    await _service.dismissMatch(matchId);
  }
}

final aiMatchNotifierProvider = StateNotifierProvider<AiMatchNotifier, AsyncValue<void>>((ref) {
  return AiMatchNotifier(ref.watch(aiServiceProvider));
});
