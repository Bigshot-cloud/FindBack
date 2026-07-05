import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item_model.dart';
import 'items_provider.dart';

final rewardItemsProvider = FutureProvider<List<ItemModel>>((ref) async {
  return ref.watch(itemsServiceProvider).getRewardedItems();
});
