import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qurinom_chat_demo/chat_bloc.dart';
import 'package:qurinom_chat_demo/chat_event.dart';
import 'package:qurinom_chat_demo/chat_state.dart';
import 'package:qurinom_chat_demo/user.dart';

class HomeScreen extends StatefulWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch chats when screen loads
    context.read<ChatBloc>().add(FetchUserChatsEvent(widget.user.id));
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
              context.go('/login');
            },
          )
        ],
      ),
      body: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ChatsLoaded) {
            if (state.chats.isEmpty) {
              return const Center(child: Text('No chats available'));
            }
            return ListView.builder(
              itemCount: state.chats.length,
              itemBuilder: (context, index) {
                final chat = state.chats[index];
                return ListTile(
                  title: Text(chat.participantName),
                  subtitle: Text(chat.lastMessage),
                  trailing: Text(
                    _formatTime(chat.lastMessageTime),
                    style: const TextStyle(fontSize: 12),
                  ),
                  onTap: () {
                    context.push('/chat/${chat.id}/${widget.user.id}');
                  },
                );
              },
            );
          } else if (state is ChatFailure) {
            return Center(child: Text('Error: ${state.error}'));
          }
          return const Center(child: Text('No chats'));
        },
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
    return '${dateTime.day}/${dateTime.month}';
  }
}