import 'package:equatable/equatable.dart';
import 'package:qurinom_chat_demo/models/chat.dart';

abstract class ChatsState extends Equatable {
  const ChatsState();

  @override
  List<Object> get props => [];
}

class ChatsInitial extends ChatsState {}

class ChatsLoading extends ChatsState {}

class ChatsLoaded extends ChatsState {
  final List<Chat> chats;

  const ChatsLoaded(this.chats);

  @override
  List<Object> get props => [chats];
}

class ChatsFailure extends ChatsState {
  final String error;

  const ChatsFailure(this.error);

  @override
  List<Object> get props => [error];
}
