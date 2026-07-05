import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/item_card.dart';

class ReportHistoryScreen extends StatelessWidget {
  const ReportHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Item Reports'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.p24),
        itemCount: 2,
        itemBuilder: (context, index) {
          return ItemCard(
            title: 'My Report $index',
            status: index == 0 ? 'Lost' : 'Found',
            location: 'Near me',
            timeAgo: 'Reported 1d ago',
            isLost: index == 0,
            onTap: () {},
          );
        },
      ),
    );
  }
}
