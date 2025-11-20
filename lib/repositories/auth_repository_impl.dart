import 'package:qurinom_chat_demo/core/api_service.dart';
import 'package:qurinom_chat_demo/models/user.dart';
import 'package:qurinom_chat_demo/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService apiService;

  AuthRepositoryImpl({required this.apiService});

  @override
  Future<User> login({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await apiService.post(
        endpoint: '/user/login',
        body: {
          'email': email,
          'password': password,
          'role': role,
        },
      );

      final user = User.fromJson(response['user'] ?? response);
      
      // Persist user data
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setString('token', user.token);
      await prefs.setString('email', email);
      await prefs.setString('role', role);

      return user;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
