import 'dart:async';
import 'dart:io';

class SocketService {
  late Socket _socket;
  final String _host = '45.129.87.38';
  final int _port = 6065;

  final StreamController<Map<String, dynamic>> _messageStreamController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get messageStream =>
      _messageStreamController.stream;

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
