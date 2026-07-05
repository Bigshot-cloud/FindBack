import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../widgets/filter_chip.dart';
import '../widgets/person_card.dart';
import '../widgets/search_bar.dart';

class PeopleDashboard extends StatefulWidget {
  const PeopleDashboard({super.key});

  @override
  State<PeopleDashboard> createState() => _PeopleDashboardState();
}

class _PeopleDashboardState extends State<PeopleDashboard> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('People Home'),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.aiMatches),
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
                const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 20),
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
                    title: 'Report Missing Person',
                    subtitle: 'Report someone who is missing',
                    color: AppColors.lostRed,
                    icon: Icons.person_add_rounded,
                    onTap: () => context.push(RouteNames.reportMissingPerson),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionCard(
                    title: 'Report Found Person',
                    subtitle: 'Report someone who is found',
                    color: AppColors.foundGreen,
                    icon: Icons.how_to_reg_rounded,
                    onTap: () => context.push(RouteNames.reportFoundPerson),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Search Bar
            const PeopleSearchBar(),
            const SizedBox(height: 24),

            // Filters
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Children', 'Adults', 'Elderly'].map((filter) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: PeopleFilterChip(
                      label: filter,
                      isSelected: selectedFilter == filter,
                      onTap: () => setState(() => selectedFilter = filter),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),

            // Active Alerts Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Active Alerts Near You',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => context.push(RouteNames.searchPeople),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Alerts List
            PersonCard(
              name: 'Aarav Sharma',
              status: 'Missing Child',
              location: 'Green Park Area',
              timeAgo: '15m ago',
              isMissing: true,
              onTap: () => context.push(RouteNames.personDetails),
            ),
            PersonCard(
              name: 'Sunita Devi',
              status: 'Missing Elderly',
              location: 'Lajpat Nagar',
              timeAgo: '30m ago',
              isMissing: true,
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
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textLight,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      onTap: (index) {
        if (index == 1) context.push(RouteNames.nearbyPeople);
        if (index == 2) context.push(RouteNames.reportMissingPerson);
        if (index == 3) context.push(RouteNames.aiMatches);
        if (index == 4) context.push(RouteNames.profile);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Map'),
        BottomNavigationBarItem(
          icon: CircleAvatar(
            backgroundColor: AppColors.primary,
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
