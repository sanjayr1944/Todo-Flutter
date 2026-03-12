import '../entities/chat_entity.dart';

abstract class ChatRepository {
  Stream<List<ChatEntity>> getUserChats(String userId);
  Stream<List<MessageEntity>> getChatMessages(String chatId);
  Future<void> sendMessage(MessageEntity message);
  Future<void> markMessagesAsRead(String chatId, String userId);
  Future<String> createOrGetChat(String userId1, String userId2);
}
