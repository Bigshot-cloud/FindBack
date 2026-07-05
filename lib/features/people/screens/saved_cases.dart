import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/person_card.dart';

class SavedCasesScreen extends StatelessWidget {
  const SavedCasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Cases'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.p24),
        itemCount: 1,
        itemBuilder: (context, index) {
          return PersonCard(
            name: 'Aarav Sharma',
            status: 'Missing',
            location: 'Green Park Area',
            timeAgo: 'Saved 1h ago',
            isMissing: true,
            onTap: () {},
          );
        },
      ),
    );
  }
}
