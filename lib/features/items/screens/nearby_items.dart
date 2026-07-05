import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class NearbyItemsScreen extends StatelessWidget {
  const NearbyItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Items'),
      ),
      body: Stack(
        children: [
          // Map Placeholder
          Container(
            color: AppColors.surfaceVariant,
            child: const Center(
              child: Icon(Icons.map_rounded, size: 64, color: AppColors.secondary),
            ),
          ),
          
          // Filters
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Row(
              children: [
                _buildMapFilter(context, 'All', true),
                const SizedBox(width: 8),
                _buildMapFilter(context, 'Lost', false),
                const SizedBox(width: 8),
                _buildMapFilter(context, 'Found', false),
              ],
            ),
          ),

          // Selected Item Preview
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.inventory_2_rounded, color: AppColors.secondary),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Black Wallet', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Found • Connaught Place', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapFilter(BuildContext context, String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.secondary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
