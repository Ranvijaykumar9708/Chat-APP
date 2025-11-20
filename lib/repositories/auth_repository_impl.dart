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

      // Handle both response formats: {user: {...}} or direct {...}
      final userData = response['user'] ?? response;
      final user = User.fromJson(userData);
      
      // Persist user data
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setString('token', user.token);
      if (email.isNotEmpty) await prefs.setString('email', email);
      if (role.isNotEmpty) await prefs.setString('role', role);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
