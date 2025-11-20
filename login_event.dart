import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginButtonPressed extends LoginEvent {
  final String email;
  final String password;
  final String role;

  const LoginButtonPressed(
      {required this.email, required this.password, required this.role});

  @override
  List<Object> get props => [email, password, role];
}