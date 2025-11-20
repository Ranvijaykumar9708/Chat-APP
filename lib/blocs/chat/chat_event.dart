import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

class FetchMessagesRequested extends ChatEvent {
  final String chatId;

  const FetchMessagesRequested(this.chatId);

  @override
  List<Object> get props => [chatId];
}

class SendMessageRequested extends ChatEvent {
  final String chatId;
  final String senderId;
  final String content;
  final String messageType;
  final String fileUrl;

  const SendMessageRequested({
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

class RefreshMessagesRequested extends ChatEvent {
  final String chatId;

  const RefreshMessagesRequested(this.chatId);

  @override
  List<Object> get props => [chatId];
}
