import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/errors/app_exceptions.dart';
import '../models/item_model.dart';
import '../services/items_service.dart';

final itemsServiceProvider = Provider((ref) => ItemsService());

/// Provider for a simple, non-paginated list (Legacy support)
final itemsListProvider = FutureProvider<List<ItemModel>>((ref) async {
  try {
    return await ref.watch(itemsServiceProvider).getItems();
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});

/// Paginated list provider for better performance
final itemsPaginationProvider = StateNotifierProvider<ItemsPaginationNotifier, AsyncValue<List<ItemModel>>>((ref) {
  return ItemsPaginationNotifier(ref.watch(itemsServiceProvider));
});

class ItemsPaginationNotifier extends StateNotifier<AsyncValue<List<ItemModel>>> {
  final ItemsService _service;
  DocumentSnapshot? _lastDoc;
  bool _hasMore = true;

  ItemsPaginationNotifier(this._service) : super(const AsyncLoading()) {
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    try {
      final (items, lastDoc) = await _service.getItemsPaginated(limit: 10);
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
      final (newItems, lastDoc) = await _service.getItemsPaginated(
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

final rewardedItemsProvider = FutureProvider<List<ItemModel>>((ref) async {
  try {
    return await ref.watch(itemsServiceProvider).getRewardedItems();
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});

final myItemReportsProvider = FutureProvider.family<List<ItemModel>, String>((ref, userId) async {
  try {
    return await ref.watch(itemsServiceProvider).getMyReports(userId);
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});

final savedItemsProvider = FutureProvider.family<List<ItemModel>, String>((ref, userId) async {
  try {
    return await ref.watch(itemsServiceProvider).getSavedItems(userId);
  } catch (e) {
    throw ExceptionHandler.handle(e).message;
  }
});
