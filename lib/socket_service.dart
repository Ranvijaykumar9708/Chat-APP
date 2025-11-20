import 'dart:async';
import 'dart:io';
import 'package:qurinom_chat_demo/message_model.dart';

class SocketService {
  late Socket _socket;
  final String _host = '45.129.87.38';
  final int _port = 6065;
  
  final StreamController<Message> _messageStreamController =
      StreamController<Message>.broadcast();

  Stream<Message> get messageStream => _messageStreamController.stream;

  bool _isConnected = false;

  bool get isConnected => _isConnected;

  Future<void> connect() async {
    try {
      _socket = await Socket.connect(_host, _port);
      _isConnected = true;
      _listen();
    } catch (e) {
      _isConnected = false;
      throw Exception('Failed to connect to socket: $e');
    }
  }

  void _listen() {
    _socket.listen(
      (data) {
        // Handle incoming messages from socket
        // Parse the data as needed based on your API format
        // For now, we'll just print it
      },
      onError: (error) {
        _messageStreamController.addError(error);
        _isConnected = false;
      },
      onDone: () {
        _isConnected = false;
      },
    );
  }

  void sendMessage(Message message) {
    if (_isConnected) {
      // Send message through socket
      // Format: based on your API requirements
      final messageJson = message.toJson();
      _socket.write(messageJson.toString());
    }
  }

  void receiveMessage(Message message) {
    _messageStreamController.add(message);
  }

  void disconnect() {
    if (_isConnected) {
      _socket.close();
      _isConnected = false;
    }
  }

  void dispose() {
    _messageStreamController.close();
    disconnect();
  }
}
