import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/message_model.dart';
import '../models/conversation_model.dart';
import '../services/message_service.dart';

final messageServiceProvider = Provider((ref) => MessageService());

final conversationsProvider = StreamProvider.family<List<ConversationModel>, String>((ref, userId) {
  return ref.watch(messageServiceProvider).getConversations(userId);
});

final chatMessagesProvider = StreamProvider.family<List<MessageModel>, String>((ref, conversationId) {
  return ref.watch(messageServiceProvider).getMessages(conversationId);
});

final messageActionProvider = Provider((ref) => ref.watch(messageServiceProvider));
