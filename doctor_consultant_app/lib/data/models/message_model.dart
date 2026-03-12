import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/chat_entity.dart';

class MessageModel extends MessageEntity {
  MessageModel({
    required super.messageId,
    required super.chatId,
    required super.senderId,
    required super.message,
    required super.timestamp,
    required super.readStatus,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json, String id) {
    return MessageModel(
      messageId: id,
      chatId: json['chatId'] ?? '',
      senderId: json['senderId'] ?? '',
      message: json['message'] ?? '',
      timestamp: (json['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      readStatus: json['readStatus'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'senderId': senderId,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
      'readStatus': readStatus,
    };
  }
}
