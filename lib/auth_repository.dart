import 'package:qurinom_chat_demo/user.dart';


abstract class AuthRepository {
  Future<User> login({
    required String email,
    required String password,
    required String role,
  });
}