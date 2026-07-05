import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../../authentication/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_option_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.editProfile),
            icon: const Icon(Icons.edit_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: profileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const Center(child: Text('Unable to load profile data.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                ProfileHeader(
                  name: profile.name,
                  email: profile.email,
                  imageUrl: profile.profileImageUrl,
                  isVerified: profile.isVerified,
                  onEditProfile: () => context.push(RouteNames.editProfile),
                  onVerificationTap: () => context.push(RouteNames.verification),
                ),
                const SizedBox(height: 32),
                _buildOptionsSection(context, ref),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, stack) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildOptionsSection(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Activity',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ProfileOptionTile(
                  title: 'My Reports',
                  icon: Icons.history_rounded,
                  trailingText: '12',
                  onTap: () => context.push(RouteNames.peopleReportHistory),
                ),
                _buildDivider(),
                ProfileOptionTile(
                  title: 'Saved Items',
                  icon: Icons.bookmark_rounded,
                  trailingText: '8',
                  onTap: () => context.push(RouteNames.savedItems),
                ),
                _buildDivider(),
                ProfileOptionTile(
                  title: 'My Messages',
                  icon: Icons.chat_bubble_rounded,
                  trailingText: '3 new',
                  onTap: () => context.push(RouteNames.messages),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Settings',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ProfileOptionTile(
                  title: 'Settings',
                  icon: Icons.settings_rounded,
                  onTap: () => context.push(RouteNames.settings),
                ),
                _buildDivider(),
                ProfileOptionTile(
                  title: 'Help & Support',
                  icon: Icons.help_outline_rounded,
                  onTap: () => context.push(RouteNames.helpCenter),
                ),
                _buildDivider(),
                ProfileOptionTile(
                  title: 'About Us',
                  icon: Icons.info_outline_rounded,
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: ProfileOptionTile(
              title: 'Logout',
              icon: Icons.logout_rounded,
              iconColor: AppColors.error,
              textColor: AppColors.error,
              onTap: () async {
                await ref.read(authNotifierProvider.notifier).logout();
                // Redirection is handled by the Router automatically
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      indent: 56,
      endIndent: 16,
      height: 1,
      thickness: 0.5,
    );
  }
}
