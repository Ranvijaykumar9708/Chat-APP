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
      final user = await authRepository.login(
        email: event.email,
        password: event.password,
        role: event.role,
      );
      
      if (user.id.isEmpty || user.token.isEmpty) {
        emit(const AuthFailure(error: 'Invalid user response from server'));
        return;
      }
      
      emit(AuthSuccess(user: user));
    } on ApiException catch (e) {
      emit(AuthFailure(error: 'Login failed: ${e.message}'));
    } catch (e) {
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
