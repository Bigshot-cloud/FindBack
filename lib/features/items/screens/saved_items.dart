import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/item_card.dart';

class SavedItemsScreen extends StatelessWidget {
  const SavedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Items'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.p24),
        itemCount: 2,
        itemBuilder: (context, index) {
          return ItemCard(
            title: 'Saved Item $index',
            status: 'Lost',
            location: 'Nearby Area',
            timeAgo: 'Saved 2h ago',
            isLost: true,
            onTap: () {},
          );
        },
      ),
    );
  }
}
