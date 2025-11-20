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
      print('[AuthRepository] Login: email=$email, role=$role');
      
      final response = await apiService.post(
        endpoint: '/user/login',
        body: {
          'email': email,
          'password': password,
          'role': role,
        },
      );

      print('[AuthRepository] Response received: ${response.runtimeType}');
      print('[AuthRepository] Response keys: ${response is Map ? response.keys.toList() : 'N/A'}');

      // API returns: {token: "...", user: {...}}
      final token = response['token'] as String? ?? '';
      final userJsonRaw = response['user'] ?? response;
      final userJson = userJsonRaw is Map<String, dynamic> 
          ? userJsonRaw 
          : Map<String, dynamic>.from(userJsonRaw as Map);
      
      print('[AuthRepository] Token: ${token.isNotEmpty ? 'Present' : 'MISSING'}');
      print('[AuthRepository] User JSON keys: ${userJson.keys.toList()}');
      
      if (token.isEmpty) {
        throw Exception('No token received from server');
      }
      
      final user = User.fromJson(userJson);
      
      print('[AuthRepository] Parsed user: id=${user.id}, email=${user.email}, role=${user.role}');
      
      // Verify we have required fields
      if (user.id.isEmpty) {
        throw Exception('Invalid user ID in response');
      }
      
      // Persist user data with token from root level
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setString('token', token);
      await prefs.setString('email', email);
      await prefs.setString('role', role);

      print('[AuthRepository] User data saved to SharedPreferences');

      // Return user with the token from API response
      return User(
        id: user.id,
        token: token,
        email: user.email ?? email,
        role: user.role ?? role,
      );
    } catch (e) {
      print('[AuthRepository] Login failed: $e');
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
