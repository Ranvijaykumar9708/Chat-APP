import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:qurinom_chat_demo/auth_repository_impl.dart';
import 'package:qurinom_chat_demo/chat_bloc.dart';
import 'package:qurinom_chat_demo/chat_detail_screen.dart';
import 'package:qurinom_chat_demo/chat_repository_impl.dart';
import 'package:qurinom_chat_demo/home_screen.dart';
import 'package:qurinom_chat_demo/login_bloc.dart';
import 'package:qurinom_chat_demo/login_screen.dart';
import 'package:qurinom_chat_demo/login_response_model.dart';

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
        path: '/login',
        builder: (context, state) {
          return BlocProvider(
            create: (context) => LoginBloc(
              authRepository: AuthRepositoryImpl(client: http.Client()),
            ),
            child: const LoginScreen(),
          );
        }),
    GoRoute(
      path: '/home',
      builder: (context, state) {
        // Extract user from GoRouter extra
        final user = state.extra as LoginResponseModel?;
        return BlocProvider(
          create: (context) => ChatBloc(
            chatRepository: ChatRepositoryImpl(client: http.Client()),
          ),
          child: HomeScreen(user: user!),
        );
      },
    ),
    GoRoute(
      path: '/chat/:chatId/:userId',
      builder: (context, state) {
        final chatId = state.pathParameters['chatId']!;
        final userId = state.pathParameters['userId']!;
        return BlocProvider(
          create: (context) => ChatBloc(
            chatRepository: ChatRepositoryImpl(client: http.Client()),
          ),
          child: ChatDetailScreen(chatId: chatId, userId: userId),
        );
      },
    ),
  ],
);

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Qurinom Chat',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _router,
    );
  }
}