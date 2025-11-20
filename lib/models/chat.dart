import 'package:equatable/equatable.dart';

class Chat extends Equatable {
  final String id;
  final String participantId;
  final String participantName;
  final String lastMessage;
  final DateTime lastMessageTime;

  const Chat({
    required this.id,
    required this.participantId,
    required this.participantName,
    required this.lastMessage,
    required this.lastMessageTime,
  });

  factory Chat.fromJson(Map<String, dynamic> json) {
    try {
      final lastMessageTimeStr = json['lastMessageTime'];
      DateTime parsedTime = DateTime.now();
      
      if (lastMessageTimeStr != null && lastMessageTimeStr is String) {
        parsedTime = DateTime.parse(lastMessageTimeStr);
      } else if (lastMessageTimeStr is int) {
        parsedTime = DateTime.fromMillisecondsSinceEpoch(lastMessageTimeStr);
      }
      
      return Chat(
        id: (json['_id'] ?? json['id'] ?? '').toString(),
        participantId: (json['participantId'] ?? '').toString(),
        participantName: (json['participantName'] ?? json['name'] ?? '').toString(),
        lastMessage: (json['lastMessage'] ?? json['content'] ?? '').toString(),
        lastMessageTime: parsedTime,
      );
    } catch (e) {
      throw Exception('Error parsing Chat: $e');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'participantId': participantId,
      'participantName': participantName,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.toIso8601String(),
    };
  }

  @override
  List<Object?> get props =>
      [id, participantId, participantName, lastMessage, lastMessageTime];
}
