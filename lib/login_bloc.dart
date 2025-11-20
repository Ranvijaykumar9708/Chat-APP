import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_chat_demo/auth_repository.dart';
import 'package:qurinom_chat_demo/login_event.dart';
import 'package:qurinom_chat_demo/login_response_model.dart';
import 'package:qurinom_chat_demo/login_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginButtonPressed);
  }

  void _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try {
      final user = await authRepository.login(
        email: event.email,
        password: event.password,
        role: event.role,
      ) as LoginResponseModel;
      
      // Persist user data using SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setString('token', user.token);
      await prefs.setString('email', event.email);
      await prefs.setString('role', event.role);
      
      emit(LoginSuccess(user: user));
    } catch (e) {
      // In a real app, parse the error message properly
      if (e is Exception) {
        emit(LoginFailure(error: e.toString()));
      } else {
        emit(const LoginFailure(error: 'An unknown error occurred.'));
      }
    }
  }
}