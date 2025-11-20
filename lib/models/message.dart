import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String chatId;
  final String senderId;
  final String content;
  final String messageType;
  final String fileUrl;
  final DateTime createdAt;

  const Message({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.messageType,
    required this.fileUrl,
    required this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    try {
      final createdAtStr = json['createdAt'];
      DateTime parsedTime = DateTime.now();
      
      if (createdAtStr != null && createdAtStr is String) {
        parsedTime = DateTime.parse(createdAtStr);
      } else if (createdAtStr is int) {
        parsedTime = DateTime.fromMillisecondsSinceEpoch(createdAtStr);
      }
      
      return Message(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        chatId: (json['chatId'] ?? '').toString(),
        senderId: (json['senderId'] ?? json['sender'] ?? '').toString(),
        content: (json['content'] ?? json['text'] ?? '').toString(),
        messageType: (json['messageType'] ?? json['type'] ?? 'text').toString(),
        fileUrl: (json['fileUrl'] ?? json['file'] ?? '').toString(),
        createdAt: parsedTime,
      );
    } catch (e) {
      throw Exception('Error parsing Message: $e');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'chatId': chatId,
      'senderId': senderId,
      'content': content,
      'messageType': messageType,
      'fileUrl': fileUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props =>
      [id, chatId, senderId, content, messageType, fileUrl, createdAt];
}
