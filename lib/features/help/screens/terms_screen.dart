import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.p24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Terms of Service', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(
              'By accessing the FindBack application, you are agreeing to be bound by these terms of service, all applicable laws and regulations, and agree that you are responsible for compliance with any applicable local laws.',
              style: TextStyle(height: 1.5),
            ),
            SizedBox(height: 24),
            Text('Use License', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text(
              'Permission is granted to temporarily download one copy of the materials on FindBack\'s website for personal, non-commercial transitory viewing only.',
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
