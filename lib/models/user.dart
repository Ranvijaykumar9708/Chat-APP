import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String token;
  final String? email;
  final String? role;

  const User({
    required this.id,
    required this.token,
    this.email,
    this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      token: json['token'] ?? '',
      email: json['email'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'token': token,
      if (email != null) 'email': email,
      if (role != null) 'role': role,
    };
  }

  @override
  List<Object?> get props => [id, token, email, role];
}
