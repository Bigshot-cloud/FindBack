import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/category_card.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: GridView.count(
        crossAxisCount: 3,
        padding: const EdgeInsets.all(AppSizes.p24),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          CategoryCard(title: 'Wallet', icon: Icons.wallet_rounded, onTap: () {}),
          CategoryCard(title: 'Keys', icon: Icons.vpn_key_rounded, onTap: () {}),
          CategoryCard(title: 'Phones', icon: Icons.phone_android_rounded, onTap: () {}),
          CategoryCard(title: 'Bags', icon: Icons.shopping_bag_rounded, onTap: () {}),
          CategoryCard(title: 'Documents', icon: Icons.description_rounded, onTap: () {}),
          CategoryCard(title: 'Electronics', icon: Icons.laptop_rounded, onTap: () {}),
          CategoryCard(title: 'Pets', icon: Icons.pets_rounded, onTap: () {}),
          CategoryCard(title: 'Others', icon: Icons.more_horiz_rounded, onTap: () {}),
        ],
      ),
    );
  }
}
