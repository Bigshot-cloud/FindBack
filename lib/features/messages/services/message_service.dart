import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';
import '../models/conversation_model.dart';
import '../repository/message_repository.dart';

class MessageService implements MessageRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Stream<List<ConversationModel>> getConversations(String userId) {
    return _firestore
        .collection('conversations')
        .where('participantIds', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ConversationModel.fromMap(doc.data()))
            .toList());
  }

  @override
  Stream<List<MessageModel>> getMessages(String conversationId) {
    return _firestore
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MessageModel.fromMap(doc.data()))
            .toList());
  }

  @override
  Future<void> sendMessage(String conversationId, MessageModel message) async {
    final batch = _firestore.batch();
    
    final messageDoc = _firestore
        .collection('conversations')
        .doc(conversationId)
        .collection('messages')
        .doc(message.id);
    
    batch.set(messageDoc, message.toMap());
    
    final conversationDoc = _firestore.collection('conversations').doc(conversationId);
    batch.update(conversationDoc, {
      'lastMessage': message.text,
      'lastMessageTime': message.timestamp.toIso8601String(),
    });
    
    await batch.commit();
  }

  @override
  Future<void> markAsRead(String conversationId, String userId) async {
    await _firestore.collection('conversations').doc(conversationId).update({
      'unreadCounts.$userId': 0,
    });
  }

  @override
  Future<void> archiveConversation(String conversationId) async {
    await _firestore.collection('conversations').doc(conversationId).update({
      'isArchived': true,
    });
  }
}
