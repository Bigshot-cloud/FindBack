import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';
import '../models/category_model.dart';

abstract class ItemsRepository {
  /// Fetches a paginated list of items.
  Future<(List<ItemModel>, DocumentSnapshot?)> getItemsPaginated({
    DocumentSnapshot? lastDocument,
    int limit = 10,
  });

  Future<List<ItemModel>> getItems();
  Future<ItemModel?> getItemById(String id);
  Future<void> reportItem(ItemModel item);
  Future<List<CategoryModel>> getCategories();
  Future<List<ItemModel>> getItemsByCategory(String categoryId);
  Future<List<ItemModel>> getRewardedItems();
  Future<List<ItemModel>> getMyReports(String userId);
  Future<List<ItemModel>> searchItems(String query);
  Future<void> saveItem(String userId, String itemId);
  Future<List<ItemModel>> getSavedItems(String userId);
}
