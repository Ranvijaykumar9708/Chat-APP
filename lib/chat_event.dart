import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

class FetchUserChatsEvent extends ChatEvent {
  final String userId;

  const FetchUserChatsEvent(this.userId);

  @override
  List<Object> get props => [userId];
}

class FetchChatMessagesEvent extends ChatEvent {
  final String chatId;

  const FetchChatMessagesEvent(this.chatId);

  @override
  List<Object> get props => [chatId];
}

class SendMessageEvent extends ChatEvent {
  final String chatId;
  final String senderId;
  final String content;
  final String messageType;
  final String fileUrl;

  const SendMessageEvent({
    required this.chatId,
    required this.senderId,
    required this.content,
    required this.messageType,
    required this.fileUrl,
  });

  @override
  List<Object> get props =>
      [chatId, senderId, content, messageType, fileUrl];
}
