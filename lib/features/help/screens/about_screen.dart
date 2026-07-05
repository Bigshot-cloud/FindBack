import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About FindBack'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.p24),
        child: Column(
          children: [
            const SizedBox(height: 32),
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.location_on_rounded, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text(
              'FindBack',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: AppColors.textLight),
            ),
            const SizedBox(height: 48),
            const Text(
              'Our mission is to leverage technology and community power to reunite families with their missing loved ones and help people recover lost belongings. Together, we can build a safer and more helpful community.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.6, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 48),
            const Divider(),
            const SizedBox(height: 24),
            const Text(
              '© 2024 FindBack Inc. All rights reserved.',
              style: TextStyle(fontSize: 12, color: AppColors.textLight),
            ),
          ],
        ),
      ),
    );
  }
}
