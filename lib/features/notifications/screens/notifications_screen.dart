import 'package:flutter/material.dart';
import '../../../core/constants/app_sizes.dart';
import '../models/notification_model.dart';
import '../widgets/notification_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for UI demonstration
    final List<NotificationModel> notifications = [
      NotificationModel(
        id: '1',
        title: 'Possible match found!',
        body: 'Our system found a potential match for your lost item report.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        type: NotificationType.match,
        isRead: false,
      ),
      NotificationModel(
        id: '2',
        title: 'Report Approved',
        body: 'Your item report has been approved and published.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: NotificationType.approved,
        isRead: true,
      ),
      NotificationModel(
        id: '3',
        title: 'Report Viewed',
        body: 'Someone viewed your missing person report.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        type: NotificationType.viewed,
        isRead: true,
      ),
      NotificationModel(
        id: '4',
        title: 'New Message',
        body: 'Ankit Verma sent you a message regarding your report.',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        type: NotificationType.message,
        isRead: true,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Mark all as read'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(AppSizes.p20),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return NotificationTile(
                  notification: notifications[index],
                  onTap: () {},
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_rounded,
            size: 80,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No notifications yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'We\'ll notify you when something important happens.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
