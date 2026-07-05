import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'profile_avatar.dart';
import 'verification_badge.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final String? imageUrl;
  final bool isVerified;
  final VoidCallback onEditProfile;
  final VoidCallback onVerificationTap;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
    this.imageUrl,
    required this.isVerified,
    required this.onEditProfile,
    required this.onVerificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileAvatar(
          imageUrl: imageUrl,
          radius: 50,
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          email,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 16),
        VerificationBadge(
          isVerified: isVerified,
          onTap: onVerificationTap,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStatItem(context, '12', 'Reports'),
            _buildStatDivider(),
            _buildStatItem(context, '5', 'Found'),
            _buildStatDivider(),
            _buildStatItem(context, '150', 'Points'),
          ],
        ),
      ],
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      height: 24,
      width: 1,
      color: AppColors.outlineVariant,
    );
  }
}
