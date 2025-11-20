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
    context.read<ChatsBloc>().add(FetchChatsRequested(widget.user.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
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
              if (state.chats.isEmpty) {
                return const Center(child: Text('No chats available'));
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
              return Center(child: Text('Error: ${state.error}'));
            }
            return const Center(child: Text('No chats'));
          },
        ),
      ),
    );
  }
}
