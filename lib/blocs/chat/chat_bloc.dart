import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_chat_demo/blocs/chat/chat_event.dart';
import 'package:qurinom_chat_demo/blocs/chat/chat_state.dart';
import 'package:qurinom_chat_demo/repositories/chat_repository.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;

  ChatBloc({required this.chatRepository}) : super(ChatInitial()) {
    on<FetchMessagesRequested>(_onFetchMessagesRequested);
    on<SendMessageRequested>(_onSendMessageRequested);
    on<RefreshMessagesRequested>(_onRefreshMessagesRequested);
  }

  Future<void> _onFetchMessagesRequested(
    FetchMessagesRequested event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final messages = await chatRepository.getChatMessages(event.chatId);
      emit(ChatMessagesLoaded(messages));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onSendMessageRequested(
    SendMessageRequested event,
    Emitter<ChatState> emit,
  ) async {
    try {
      final message = await chatRepository.sendMessage(
        chatId: event.chatId,
        senderId: event.senderId,
        content: event.content,
        messageType: event.messageType,
        fileUrl: event.fileUrl,
      );
      emit(ChatMessageSent(message));
      // Fetch updated messages
      final messages = await chatRepository.getChatMessages(event.chatId);
      emit(ChatMessagesLoaded(messages));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onRefreshMessagesRequested(
    RefreshMessagesRequested event,
    Emitter<ChatState> emit,
  ) async {
    try {
      final messages = await chatRepository.getChatMessages(event.chatId);
      emit(ChatMessagesLoaded(messages));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }
}
