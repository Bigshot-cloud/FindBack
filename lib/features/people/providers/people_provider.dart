import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/errors/app_exceptions.dart';
import '../models/person_model.dart';
import '../services/people_service.dart';

final peopleServiceProvider = Provider((ref) => PeopleService());

/// Provider for a simple, non-paginated list (Legacy support)
final peopleListProvider = FutureProvider<List<PersonModel>>((ref) async {
  try {
    return await ref.watch(peopleServiceProvider).getPeople();
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});

/// Paginated list provider for better performance
final peoplePaginationProvider = StateNotifierProvider<PeoplePaginationNotifier, AsyncValue<List<PersonModel>>>((ref) {
  return PeoplePaginationNotifier(ref.watch(peopleServiceProvider));
});

class PeoplePaginationNotifier extends StateNotifier<AsyncValue<List<PersonModel>>> {
  final PeopleService _service;
  DocumentSnapshot? _lastDoc;
  bool _hasMore = true;

  PeoplePaginationNotifier(this._service) : super(const AsyncLoading()) {
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    try {
      final (items, lastDoc) = await _service.getPeoplePaginated(limit: 10);
      _lastDoc = lastDoc;
      _hasMore = items.length == 10;
      state = AsyncData(items);
    } catch (e, stack) {
      state = AsyncError(ExceptionHandler.handle(e).message, stack);
    }
  }

  Future<void> fetchNextPage() async {
    if (!_hasMore || state.isLoading) return;
    
    final currentItems = state.value ?? [];
    
    try {
      final (newItems, lastDoc) = await _service.getPeoplePaginated(
        lastDocument: _lastDoc,
        limit: 10,
      );
      _lastDoc = lastDoc;
      _hasMore = newItems.length == 10;
      state = AsyncData([...currentItems, ...newItems]);
    } catch (e, stack) {
      state = AsyncError(ExceptionHandler.handle(e).message, stack);
    }
  }
}

final myReportsProvider = FutureProvider.family<List<PersonModel>, String>((ref, userId) async {
  try {
    return await ref.watch(peopleServiceProvider).getMyReports(userId);
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});

final personDetailsProvider = FutureProvider.family<PersonModel?, String>((ref, id) async {
  try {
    return await ref.watch(peopleServiceProvider).getPersonById(id);
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});
