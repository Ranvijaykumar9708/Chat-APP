import 'package:qurinom_chat_demo/user.dart';

class LoginResponseModel extends User {
  const LoginResponseModel({required super.id, required super.token});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    // The API response has the user data nested under a 'user' key
    final userJson = json['user'];
    return LoginResponseModel(
      id: userJson['_id'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'token': token};
  }
}