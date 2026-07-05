import '../models/message_model.dart';
import '../models/conversation_model.dart';

abstract class MessageRepository {
  Stream<List<ConversationModel>> getConversations(String userId);
  Stream<List<MessageModel>> getMessages(String conversationId);
  Future<void> sendMessage(String conversationId, MessageModel message);
  Future<void> markAsRead(String conversationId, String userId);
  Future<void> archiveConversation(String conversationId);
}
