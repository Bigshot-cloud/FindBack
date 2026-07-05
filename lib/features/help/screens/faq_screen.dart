import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/faq_tile.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.p24),
        children: const [
          Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          FaqTile(
            question: 'How does FindBack work?',
            answer: 'FindBack is a community-driven platform where users can report missing people or lost items. Our AI matching system analyzes reports to find potential matches and notifies users automatically.',
          ),
          FaqTile(
            question: 'Is my data secure?',
            answer: 'Yes, we take privacy and security seriously. Your personal information is encrypted and only used to help you find your lost belongings or missing loved ones.',
          ),
          SizedBox(height: 24),
          Text(
            'Reporting',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          FaqTile(
            question: 'How do I report a missing person?',
            answer: 'Go to the People section and tap "Report Missing Person". Fill in the details, including photos, last seen location, and clothing description.',
          ),
          FaqTile(
            question: 'Can I offer a reward for my lost item?',
            answer: 'Yes, when reporting a lost item, you have an optional field to specify a reward amount.',
          ),
        ],
      ),
    );
  }
}
