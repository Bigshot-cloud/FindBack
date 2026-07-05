import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../widgets/item_card.dart';
import '../widgets/search_bar.dart';

class SearchItemsScreen extends StatelessWidget {
  const SearchItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Items'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(AppSizes.p24),
            child: ItemsSearchBar(hintText: 'Search for keys, bags, wallets...'),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.p24),
              itemCount: 4,
              itemBuilder: (context, index) {
                return ItemCard(
                  title: 'Item $index',
                  status: index % 2 == 0 ? 'Lost' : 'Found',
                  location: 'Location $index',
                  timeAgo: '${index + 1}h ago',
                  isLost: index % 2 == 0,
                  onTap: () => context.push(RouteNames.itemDetails),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
