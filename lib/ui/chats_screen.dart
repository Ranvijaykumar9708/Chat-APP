import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qurinom_chat_demo/blocs/auth/auth_bloc.dart';
import 'package:qurinom_chat_demo/blocs/auth/auth_event.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_bloc.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_event.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_state.dart';
import 'package:qurinom_chat_demo/models/user.dart';
import 'package:qurinom_chat_demo/widgets/chat_tile.dart';

const String _logTag = '[ChatsScreen]';

class ChatsScreen extends StatefulWidget {
  final User user;

  const ChatsScreen({super.key, required this.user});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('$_logTag Fetching chats for user: ${widget.user.id}');
    context.read<ChatsBloc>().add(FetchChatsRequested(widget.user.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              debugPrint('$_logTag User logging out');
              context.read<AuthBloc>().add(const LogoutRequested());
              context.go('/login');
            },
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context
              .read<ChatsBloc>()
              .add(RefreshChatsRequested(widget.user.id));
        },
        child: BlocBuilder<ChatsBloc, ChatsState>(
          builder: (context, state) {
            if (state is ChatsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ChatsLoaded) {
              debugPrint('$_logTag Loaded ${state.chats.length} chats');
              if (state.chats.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 80,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No chats available',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                itemCount: state.chats.length,
                itemBuilder: (context, index) {
                  final chat = state.chats[index];
                  return ChatTile(
                    chat: chat,
                    onTap: () {
                      context.push(
                        '/chat/${chat.id}',
                        extra: widget.user.id,
                      );
                    },
                  );
                },
              );
            } else if (state is ChatsFailure) {
              debugPrint('$_logTag Error: ${state.error}');
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 80,
                      color: Colors.red.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error loading chats',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        state.error,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.red.shade400,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text('No chats'));
          },
        ),
      ),
    );
  }
}
