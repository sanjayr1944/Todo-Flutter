import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/entities/chat_entity.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../../core/constants/app_constants.dart';

class ChatRepositoryImpl implements ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Stream<List<ChatEntity>> getUserChats(String userId) {
    return _firestore.collection(AppConstants.chatsCollection)
        .where('participants', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => ChatModel.fromJson(doc.data(), doc.id)).toList());
  }

  @override
  Stream<List<MessageEntity>> getChatMessages(String chatId) {
    return _firestore.collection(AppConstants.chatsCollection)
        .doc(chatId)
        .collection(AppConstants.messagesCollection)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => MessageModel.fromJson(doc.data(), doc.id)).toList());
  }

  @override
  Future<void> sendMessage(MessageEntity message) async {
    final msgModel = MessageModel(
      messageId: message.messageId,
      chatId: message.chatId,
      senderId: message.senderId,
      message: message.message,
      timestamp: message.timestamp,
      readStatus: message.readStatus,
    );

    final batch = _firestore.batch();
    
    final msgRef = _firestore.collection(AppConstants.chatsCollection)
        .doc(message.chatId)
        .collection(AppConstants.messagesCollection)
        .doc(message.messageId);
        
    final chatRef = _firestore.collection(AppConstants.chatsCollection).doc(message.chatId);

    batch.set(msgRef, msgModel.toJson());
    batch.update(chatRef, {
      'lastMessage': message.message,
      'lastMessageTime': Timestamp.fromDate(message.timestamp),
    });

    await batch.commit();
  }

  @override
  Future<void> markMessagesAsRead(String chatId, String userId) async {
    final unreadMsgs = await _firestore.collection(AppConstants.chatsCollection)
        .doc(chatId)
        .collection(AppConstants.messagesCollection)
        .where('readStatus', isEqualTo: false)
        .where('senderId', isNotEqualTo: userId)
        .get();

    final batch = _firestore.batch();
    for (var doc in unreadMsgs.docs) {
      batch.update(doc.reference, {'readStatus': true});
    }
    if (unreadMsgs.docs.isNotEmpty) {
      await batch.commit();
    }
  }

  @override
  Future<String> createOrGetChat(String userId1, String userId2) async {
    final chatQuery = await _firestore.collection(AppConstants.chatsCollection)
        .where('participants', arrayContains: userId1)
        .get();

    for (var doc in chatQuery.docs) {
      final participants = List<String>.from(doc.data()['participants'] ?? []);
      if (participants.contains(userId2)) {
        return doc.id;
      }
    }

    final newChatRef = _firestore.collection(AppConstants.chatsCollection).doc();
    final model = ChatModel(
      chatId: newChatRef.id,
      participants: [userId1, userId2],
      lastMessage: '',
      lastMessageTime: DateTime.now(),
    );
    await newChatRef.set(model.toJson());
    return newChatRef.id;
  }
}
