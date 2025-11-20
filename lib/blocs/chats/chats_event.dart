import 'package:equatable/equatable.dart';

abstract class ChatsEvent extends Equatable {
  const ChatsEvent();

  @override
  List<Object> get props => [];
}

class FetchChatsRequested extends ChatsEvent {
  final String userId;

  const FetchChatsRequested(this.userId);

  @override
  List<Object> get props => [userId];
}

class RefreshChatsRequested extends ChatsEvent {
  final String userId;

  const RefreshChatsRequested(this.userId);

  @override
  List<Object> get props => [userId];
}
