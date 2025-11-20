import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:qurinom_chat_demo/auth_repository.dart';
import 'package:qurinom_chat_demo/constants.dart';
import 'package:qurinom_chat_demo/login_response_model.dart';



class AuthRepositoryImpl implements AuthRepository {
  final http.Client client;

  AuthRepositoryImpl({required this.client});

  @override
  Future<LoginResponseModel> login({
    required String email,
    required String password,
    required String role,
  }) async {
    final response = await client.post(
      Uri.parse('${ApiConstants.baseUrl}/user/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
        'role': role,
      }),
    );

    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body);
      return LoginResponseModel.fromJson(responseBody);
    } else {
      // You can create custom exceptions for better error handling
      throw Exception( // This is caught by the BLoC and shown to the user
          'Failed to login. Status code: ${response.statusCode}, Body: ${response.body}');
    }
  }
}