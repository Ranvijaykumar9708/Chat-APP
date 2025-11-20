// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:qurinom_chat_demo/login_state.dart';

// import 'auth_repository.dart';
// import 'login_event.dart';


// class LoginBloc extends Bloc<LoginEvent, LoginState> {
//   final AuthRepository authRepository;

//   LoginBloc({required this.authRepository}) : super(LoginInitial()) {
//     on<LoginButtonPressed>(_onLoginButtonPressed);
//   }

//   void _onLoginButtonPressed(
//     LoginButtonPressed event,
//     Emitter<LoginState> emit,
//   ) async {
//     emit(LoginLoading());
//     try {
//       final user = await authRepository.login(
//         email: event.email,
//         password: event.password,
//         role: event.role,
//       );
//       // TODO: Persist user data (token, id) using shared_preferences
//       emit(LoginSuccess(user: user));
//     } catch (e) {
//       // In a real app, parse the error message properly
//       if (e is Exception) {
//         emit(LoginFailure(error: e.toString()));
//       } else {
//         emit(const LoginFailure(error: 'An unknown error occurred.'));
//       }
//     }
//   }
// }