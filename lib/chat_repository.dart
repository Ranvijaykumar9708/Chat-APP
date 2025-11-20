import 'package:qurinom_chat_demo/chat_model.dart';
import 'package:qurinom_chat_demo/message_model.dart';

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
