import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/emergency_contact_card.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.p24),
        children: [
          const Text(
            'Keep your emergency contacts updated. They will be notified if you report a missing person or if you are in an emergency.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 24),
          EmergencyContactCard(
            name: 'Rahul Sharma',
            relation: 'Father',
            phone: '+91 98765-43210',
            onCall: () {},
            onEdit: () {},
          ),
          EmergencyContactCard(
            name: 'Priya Sharma',
            relation: 'Mother',
            phone: '+91 98765-43211',
            onCall: () {},
            onEdit: () {},
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add New Contact'),
          ),
        ],
      ),
    );
  }
}
