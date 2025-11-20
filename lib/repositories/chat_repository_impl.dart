import 'package:qurinom_chat_demo/core/api_service.dart';
import 'package:qurinom_chat_demo/models/chat.dart';
import 'package:qurinom_chat_demo/models/message.dart';
import 'package:qurinom_chat_demo/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ApiService apiService;

  ChatRepositoryImpl({required this.apiService});

  @override
  Future<List<Chat>> getUserChats(String userId) async {
    try {
      final response = await apiService.get(
        endpoint: '/chats/user-chats/$userId',
      );

      final List<dynamic> chatList = response['chats'] ?? [];
      return chatList.map((chat) => Chat.fromJson(chat)).toList();
    } catch (e) {
      throw Exception('Failed to fetch chats: $e');
    }
  }

  @override
  Future<List<Message>> getChatMessages(String chatId) async {
    try {
      final response = await apiService.get(
        endpoint: '/messages/get-messagesformobile/$chatId',
      );

      final List<dynamic> messageList = response['messages'] ?? [];
      return messageList.map((msg) => Message.fromJson(msg)).toList();
    } catch (e) {
      throw Exception('Failed to fetch messages: $e');
    }
  }

  @override
  Future<Message> sendMessage({
    required String chatId,
    required String senderId,
    required String content,
    required String messageType,
    required String fileUrl,
  }) async {
    try {
      final response = await apiService.post(
        endpoint: '/messages/sendMessage',
        body: {
          'chatId': chatId,
          'senderId': senderId,
          'content': content,
          'messageType': messageType,
          'fileUrl': fileUrl,
        },
      );

      return Message.fromJson(response['message'] ?? response);
    } catch (e) {
      throw Exception('Failed to send message: $e');
    }
  }
}
