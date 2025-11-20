import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_chat_demo/blocs/auth/auth_event.dart';
import 'package:qurinom_chat_demo/blocs/auth/auth_state.dart';
import 'package:qurinom_chat_demo/core/api_service.dart';
import 'package:qurinom_chat_demo/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      print('[AuthBloc] Login attempt for: ${event.email} (${event.role})');
      
      final user = await authRepository.login(
        email: event.email,
        password: event.password,
        role: event.role,
      );
      
      print('[AuthBloc] Login successful: ${user.id}');
      
      if (user.id.isEmpty || user.token.isEmpty) {
        print('[AuthBloc] Invalid user response: id=${user.id}, token=${user.token}');
        emit(const AuthFailure(error: 'Invalid user response from server'));
        return;
      }
      
      emit(AuthSuccess(user: user));
    } on ApiException catch (e) {
      print('[AuthBloc] ApiException: ${e.message} (status: ${e.statusCode})');
      emit(AuthFailure(error: 'Login failed: ${e.message}'));
    } catch (e) {
      print('[AuthBloc] Exception: $e');
      emit(AuthFailure(error: 'Login failed: ${e.toString()}'));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await authRepository.logout();
      emit(AuthLoggedOut());
      emit(AuthInitial());
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
