import 'package:qurinom_chat_demo/models/chat.dart';
import 'package:qurinom_chat_demo/models/message.dart';

abstract class ChatRepository {
  Future<List<Chat>> getUserChats(String userId);
  Future<List<Message>> getChatMessages(String chatId);
  Future<Message> sendMessage({
    required String chatId,
    required String senderId,
    required String content,
    required String messageType,
    required String fileUrl,
  });
}
