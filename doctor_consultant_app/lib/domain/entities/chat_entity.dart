// chat_entity.dart
class ChatEntity {
  final String chatId;
  final List<String> participants;
  final String lastMessage;
  final DateTime lastMessageTime;

  ChatEntity({
    required this.chatId,
    required this.participants,
    required this.lastMessage,
    required this.lastMessageTime,
  });
}

// message_entity.dart
class MessageEntity {
  final String messageId;
  final String chatId;
  final String senderId;
  final String message;
  final DateTime timestamp;
  final bool readStatus;

  MessageEntity({
    required this.messageId,
    required this.chatId,
    required this.senderId,
    required this.message,
    required this.timestamp,
    required this.readStatus,
  });
}
