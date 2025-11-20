import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_event.dart';
import 'package:qurinom_chat_demo/blocs/chats/chats_state.dart';
import 'package:qurinom_chat_demo/repositories/chat_repository.dart';

class ChatsBloc extends Bloc<ChatsEvent, ChatsState> {
  final ChatRepository chatRepository;

  ChatsBloc({required this.chatRepository}) : super(ChatsInitial()) {
    on<FetchChatsRequested>(_onFetchChatsRequested);
    on<RefreshChatsRequested>(_onRefreshChatsRequested);
  }

  Future<void> _onFetchChatsRequested(
    FetchChatsRequested event,
    Emitter<ChatsState> emit,
  ) async {
    emit(ChatsLoading());
    try {
      final chats = await chatRepository.getUserChats(event.userId);
      emit(ChatsLoaded(chats));
    } catch (e) {
      emit(ChatsFailure(e.toString()));
    }
  }

  Future<void> _onRefreshChatsRequested(
    RefreshChatsRequested event,
    Emitter<ChatsState> emit,
  ) async {
    try {
      final chats = await chatRepository.getUserChats(event.userId);
      emit(ChatsLoaded(chats));
    } catch (e) {
      emit(ChatsFailure(e.toString()));
    }
  }
}
