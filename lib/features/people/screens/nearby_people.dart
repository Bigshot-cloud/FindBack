import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class NearbyPeopleScreen extends StatelessWidget {
  const NearbyPeopleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Map'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list_rounded),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Map Placeholder
          Container(
            color: AppColors.surfaceVariant,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map_rounded, size: 64, color: AppColors.primary),
                  SizedBox(height: 16),
                  Text('Google Maps Integration Here', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
          
          // Floating Search Bar
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 4,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search location...',
                    border: InputBorder.none,
                    icon: Icon(Icons.search_rounded),
                  ),
                ),
              ),
            ),
          ),

          // Bottom List / Selected Person Preview
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: _buildLegend(),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _buildLegendItem(AppColors.lostRed, 'Missing Child'),
            _buildLegendItem(Colors.orange, 'Missing Elderly'),
            _buildLegendItem(AppColors.primary, 'Missing Adult'),
            _buildLegendItem(AppColors.foundGreen, 'Found Person'),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
