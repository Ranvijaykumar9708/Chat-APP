import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:qurinom_chat_demo/chat_model.dart';
import 'package:qurinom_chat_demo/chat_repository.dart';
import 'package:qurinom_chat_demo/constants.dart';
import 'package:qurinom_chat_demo/message_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final http.Client client;

  ChatRepositoryImpl({required this.client});

  @override
  Future<List<Chat>> getUserChats(String userId) async {
    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}/chats/user-chats/$userId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body);
      final List<dynamic> chatList = responseBody['chats'] ?? [];
      return chatList.map((chat) => Chat.fromJson(chat)).toList();
    } else {
      throw Exception(
          'Failed to fetch chats. Status code: ${response.statusCode}, Body: ${response.body}');
    }
  }

  @override
  Future<List<Message>> getChatMessages(String chatId) async {
    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}/messages/get-messagesformobile/$chatId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body);
      final List<dynamic> messageList = responseBody['messages'] ?? [];
      return messageList.map((msg) => Message.fromJson(msg)).toList();
    } else {
      throw Exception(
          'Failed to fetch messages. Status code: ${response.statusCode}, Body: ${response.body}');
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
    final response = await client.post(
      Uri.parse('${ApiConstants.baseUrl}/messages/sendMessage'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'chatId': chatId,
        'senderId': senderId,
        'content': content,
        'messageType': messageType,
        'fileUrl': fileUrl,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final responseBody = jsonDecode(response.body);
      return Message.fromJson(responseBody['message'] ?? responseBody);
    } else {
      throw Exception(
          'Failed to send message. Status code: ${response.statusCode}, Body: ${response.body}');
    }
  }
}
