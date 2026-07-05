import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/reward_card.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.p24),
        itemCount: 3,
        itemBuilder: (context, index) {
          return RewardCard(
            title: 'Lost iPhone 13',
            amount: '₹ 2000',
            onTap: () {},
          );
        },
      ),
    );
  }
}
