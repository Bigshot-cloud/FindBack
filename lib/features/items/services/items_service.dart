import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';
import '../models/category_model.dart';
import '../repository/items_repository.dart';

class ItemsService implements ItemsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<(List<ItemModel>, DocumentSnapshot?)> getItemsPaginated({
    DocumentSnapshot? lastDocument,
    int limit = 10,
  }) async {
    Query query = _firestore
        .collection('items')
        .orderBy('reportedAt', descending: true)
        .limit(limit);

    if (lastDocument != null) {
      query = query.startAfterDocument(lastDocument);
    }

    final snapshot = await query.get();
    final items = snapshot.docs.map((doc) => ItemModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    final lastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;

    return (items, lastDoc);
  }

  @override
  Future<List<ItemModel>> getItems() async {
    final snapshot = await _firestore.collection('items').orderBy('reportedAt', descending: true).get();
    return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
  }

  @override
  Future<ItemModel?> getItemById(String id) async {
    final doc = await _firestore.collection('items').doc(id).get();
    if (doc.exists) {
      return ItemModel.fromMap(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> reportItem(ItemModel item) async {
    await _firestore.collection('items').doc(item.id).set(item.toMap());
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final snapshot = await _firestore.collection('categories').get();
    return snapshot.docs.map((doc) => CategoryModel.fromMap(doc.data())).toList();
  }

  @override
  Future<List<ItemModel>> getItemsByCategory(String categoryId) async {
    final snapshot = await _firestore
        .collection('items')
        .where('category', isEqualTo: categoryId)
        .get();
    return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
  }

  @override
  Future<List<ItemModel>> getRewardedItems() async {
    final snapshot = await _firestore
        .collection('items')
        .where('rewardAmount', isGreaterThan: 0)
        .get();
    return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
  }

  @override
  Future<List<ItemModel>> getMyReports(String userId) async {
    final snapshot = await _firestore
        .collection('items')
        .where('reportedBy', isEqualTo: userId)
        .get();
    return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
  }

  @override
  Future<List<ItemModel>> searchItems(String query) async {
    final snapshot = await _firestore
        .collection('items')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uf8ff')
        .get();
    return snapshot.docs.map((doc) => ItemModel.fromMap(doc.data())).toList();
  }

  @override
  Future<void> saveItem(String userId, String itemId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('saved_items')
        .doc(itemId)
        .set({'savedAt': FieldValue.serverTimestamp()});
  }

  @override
  Future<List<ItemModel>> getSavedItems(String userId) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('saved_items')
        .get();
    
    List<ItemModel> savedItems = [];
    for (var doc in snapshot.docs) {
      final itemDoc = await _firestore.collection('items').doc(doc.id).get();
      if (itemDoc.exists) {
        savedItems.add(ItemModel.fromMap(itemDoc.data()!));
      }
    }
    return savedItems;
  }
}
