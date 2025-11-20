import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:qurinom_chat_demo/blocs/auth/auth_bloc.dart';
import 'package:qurinom_chat_demo/blocs/chat/chat_bloc.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_bloc.dart';
import 'package:qurinom_chat_demo/core/api_service.dart';
import 'package:qurinom_chat_demo/models/user.dart';
import 'package:qurinom_chat_demo/repositories/auth_repository_impl.dart';
import 'package:qurinom_chat_demo/repositories/chat_repository_impl.dart';
import 'package:qurinom_chat_demo/ui/chat_screen.dart';
import 'package:qurinom_chat_demo/ui/chats_screen.dart';
import 'package:qurinom_chat_demo/ui/login_screen.dart';

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) {
        return BlocProvider(
          create: (context) => AuthBloc(
            authRepository: AuthRepositoryImpl(
              apiService: ApiService(client: http.Client()),
            ),
          ),
          child: const LoginScreen(),
        );
      },
    ),
    GoRoute(
      path: '/chats',
      builder: (context, state) {
        final user = state.extra as dynamic;
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => ChatsBloc(
                chatRepository: ChatRepositoryImpl(
                  apiService: ApiService(client: http.Client()),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => AuthBloc(
                authRepository: AuthRepositoryImpl(
                  apiService: ApiService(client: http.Client()),
                ),
              ),
            ),
          ],
          child: ChatsScreen(user: user ?? const User(id: '', token: '')),
        );
      },
    ),
    GoRoute(
      path: '/chat/:chatId',
      builder: (context, state) {
        final chatId = state.pathParameters['chatId']!;
        final userId = state.extra as String?;
        return BlocProvider(
          create: (context) => ChatBloc(
            chatRepository: ChatRepositoryImpl(
              apiService: ApiService(client: http.Client()),
            ),
          ),
          child: ChatScreen(chatId: chatId, userId: userId ?? ''),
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}