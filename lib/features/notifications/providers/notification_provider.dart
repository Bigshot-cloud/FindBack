import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/notification_model.dart';
import '../services/notification_service.dart';

final notificationServiceProvider = Provider((ref) => NotificationService());

final notificationsListProvider = StreamProvider.family<List<NotificationModel>, String>((ref, userId) {
  return ref.watch(notificationServiceProvider).getNotifications(userId);
});

final unreadNotificationsCountProvider = Provider.family<int, String>((ref, userId) {
  final notificationsAsync = ref.watch(notificationsListProvider(userId));
  return notificationsAsync.when(
    data: (list) => list.where((n) => !n.isRead).length,
    loading: () => 0,
    error: (err, stack) => 0,
  );
});
