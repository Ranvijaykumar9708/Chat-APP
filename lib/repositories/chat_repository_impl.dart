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

      // Response could be {chats: [...]} or direct array or nested structure
      List<dynamic> chatList = [];
      
      if (response is Map<String, dynamic>) {
        // Try to extract chats from known keys
        if (response['chats'] != null && response['chats'] is List) {
          chatList = response['chats'] as List<dynamic>;
        } else if (response['data'] != null && response['data'] is List) {
          chatList = response['data'] as List<dynamic>;
        } else if (response['data'] != null && response['data'] is Map) {
          final data = response['data'] as Map<String, dynamic>;
          if (data['chats'] is List) {
            chatList = data['chats'] as List<dynamic>;
          }
        }
      } else if (response is List) {
        // Direct array response
        chatList = response as List<dynamic>;
      }
      
      return chatList
          .whereType<Map<String, dynamic>>()
          .map((chat) => Chat.fromJson(chat))
          .toList();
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

      // Response could be {messages: [...]} or direct array or nested structure
      List<dynamic> messageList = [];
      
      if (response is Map<String, dynamic>) {
        // Try to extract messages from known keys
        if (response['messages'] != null && response['messages'] is List) {
          messageList = response['messages'] as List<dynamic>;
        } else if (response['data'] != null && response['data'] is List) {
          messageList = response['data'] as List<dynamic>;
        } else if (response['data'] != null && response['data'] is Map) {
          final data = response['data'] as Map<String, dynamic>;
          if (data['messages'] is List) {
            messageList = data['messages'] as List<dynamic>;
          }
        }
      } else if (response is List) {
        // Direct array response
        messageList = response;
      }
      
      return messageList
          .whereType<Map<String, dynamic>>()
          .map((msg) => Message.fromJson(msg))
          .toList();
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

      // Handle both {message: {...}} and direct message object
      Map<String, dynamic> messageJson;
      if (response is Map<String, dynamic>) {
        if (response['message'] != null && response['message'] is Map) {
          messageJson = response['message'] as Map<String, dynamic>;
        } else {
          messageJson = response;
        }
      } else {
        throw Exception('Invalid response format');
      }
      
      return Message.fromJson(messageJson);
    } catch (e) {
      throw Exception('Failed to send message: $e');
    }
  }
}
