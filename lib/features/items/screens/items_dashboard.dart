import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../widgets/category_card.dart';
import '../widgets/item_card.dart';
import '../widgets/search_bar.dart';

class ItemsDashboard extends StatefulWidget {
  const ItemsDashboard({super.key});

  @override
  State<ItemsDashboard> createState() => _ItemsDashboardState();
}

class _ItemsDashboardState extends State<ItemsDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Items Home'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location info
            Row(
              children: [
                const Icon(Icons.location_on_rounded, color: AppColors.secondary, size: 20),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your location',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const Text(
                      'Green Park, Delhi',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Primary Actions
            Row(
              children: [
                Expanded(
                  child: _buildActionCard(
                    title: 'Report Lost Item',
                    subtitle: 'Report an item you lost',
                    color: Colors.blueAccent,
                    icon: Icons.assignment_late_rounded,
                    onTap: () => context.push(RouteNames.reportLostItem),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionCard(
                    title: 'Report Found Item',
                    subtitle: 'Report an item you found',
                    color: Colors.orange,
                    icon: Icons.assignment_turned_in_rounded,
                    onTap: () => context.push(RouteNames.reportFoundItem),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Search Bar
            const ItemsSearchBar(),
            const SizedBox(height: 24),

            // Categories
            const Text(
              'Popular Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CategoryCard(title: 'Wallet', icon: Icons.wallet_rounded, onTap: () {}),
                  CategoryCard(title: 'Keys', icon: Icons.vpn_key_rounded, onTap: () {}),
                  CategoryCard(title: 'Phones', icon: Icons.phone_android_rounded, onTap: () {}),
                  CategoryCard(title: 'Bags', icon: Icons.shopping_bag_rounded, onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recent Items Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Nearby Items',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Items List
            ItemCard(
              title: 'Black Wallet',
              status: 'Found',
              location: 'Connaught Place',
              timeAgo: '15m ago',
              isLost: false,
              onTap: () => context.push(RouteNames.itemDetails),
            ),
            ItemCard(
              title: 'Car Keys',
              status: 'Lost',
              location: 'India Gate',
              timeAgo: '30m ago',
              isLost: true,
              onTap: () {},
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 28),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withAlpha(204),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.secondary,
      unselectedItemColor: AppColors.textLight,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      onTap: (index) {
        if (index == 1) context.push(RouteNames.nearbyItems);
        if (index == 2) context.push(RouteNames.reportLostItem);
        if (index == 3) context.push(RouteNames.itemRewards);
        if (index == 4) context.push(RouteNames.profile);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Map'),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            backgroundColor: AppColors.secondary,
            child: Icon(Icons.add, color: Colors.white),
          ),
          label: 'Report',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.notifications_rounded), label: 'Alerts'),
        BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
      ],
    );
  }
}
