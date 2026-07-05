import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/person_card.dart';

class ReportHistoryScreen extends StatelessWidget {
  const ReportHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reports'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.p24),
        itemCount: 2,
        itemBuilder: (context, index) {
          return PersonCard(
            name: index == 0 ? 'Aarav Sharma' : 'Unknown Child',
            status: index == 0 ? 'Missing' : 'Found',
            location: index == 0 ? 'Green Park Area' : 'South Ex Market',
            timeAgo: 'Reported 2 days ago',
            isMissing: index == 0,
            onTap: () {},
          );
        },
      ),
    );
  }
}
