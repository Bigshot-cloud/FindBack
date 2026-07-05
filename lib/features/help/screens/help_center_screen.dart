import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../widgets/support_option.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How can we help you?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Search for common issues or contact our support team.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            SupportOption(
              title: 'Frequently Asked Questions',
              subtitle: 'Find answers to common queries',
              icon: Icons.help_center_rounded,
              onTap: () => context.push(RouteNames.faq),
            ),
            const SizedBox(height: 16),
            SupportOption(
              title: 'Contact Support',
              subtitle: 'Get in touch with our team',
              icon: Icons.support_agent_rounded,
              onTap: () => context.push(RouteNames.contactSupport),
            ),
            const SizedBox(height: 32),
            const Text(
              'Legal',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildLegalTile(
              context,
              title: 'Terms & Conditions',
              onTap: () => context.push(RouteNames.terms),
            ),
            _buildLegalTile(
              context,
              title: 'Privacy Policy',
              onTap: () => context.push(RouteNames.privacyPolicy),
            ),
            _buildLegalTile(
              context,
              title: 'About FindBack',
              onTap: () => context.push(RouteNames.about),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegalTile(BuildContext context, {required String title, required VoidCallback onTap}) {
    return ListTile(
      onTap: onTap,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      contentPadding: EdgeInsets.zero,
    );
  }
}
