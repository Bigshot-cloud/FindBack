import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/route_names.dart';
import '../widgets/service_card.dart';
import '../widgets/service_header.dart';

class ServiceSelectionScreen extends StatelessWidget {
  const ServiceSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.p24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSizes.p16),
              const ServiceHeader(),
              const SizedBox(height: 48),
              ServiceCard(
                title: AppStrings.peopleSection,
                description: AppStrings.peopleDesc,
                icon: Icons.people_alt_rounded,
                backgroundColor: AppColors.lostRed.withAlpha(217),
                onTap: () => context.go(RouteNames.peopleDashboard),
              ),
              const SizedBox(height: AppSizes.p20),
              ServiceCard(
                title: AppStrings.itemsSection,
                description: AppStrings.itemsDesc,
                icon: Icons.inventory_2_rounded,
                backgroundColor: AppColors.itemBlue.withAlpha(217),
                onTap: () => context.go(RouteNames.itemsDashboard),
              ),
              const Spacer(),
              _buildPrivacyBanner(context),
              const SizedBox(height: AppSizes.p16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrivacyBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.p16),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withAlpha(128),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_outlined, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Your privacy and safety are our top priority.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
