import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class EmergencyContactCard extends StatelessWidget {
  final String name;
  final String relation;
  final String phone;
  final VoidCallback onCall;
  final VoidCallback onEdit;

  const EmergencyContactCard({
    super.key,
    required this.name,
    required this.relation,
    required this.phone,
    required this.onCall,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.primary.withAlpha(25),
              child: const Icon(Icons.person_rounded, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    relation,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phone,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_rounded, size: 20, color: AppColors.textSecondary),
            ),
            IconButton(
              onPressed: onCall,
              icon: const CircleAvatar(
                backgroundColor: AppColors.primary,
                child: Icon(Icons.phone_rounded, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
