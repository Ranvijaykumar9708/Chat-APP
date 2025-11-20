import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qurinom_chat_demo/chat_event.dart';
import 'package:qurinom_chat_demo/chat_repository.dart';
import 'package:qurinom_chat_demo/chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;

  ChatBloc({required this.chatRepository}) : super(ChatInitial()) {
    on<FetchUserChatsEvent>(_onFetchUserChats);
    on<FetchChatMessagesEvent>(_onFetchChatMessages);
    on<SendMessageEvent>(_onSendMessage);
  }

  Future<void> _onFetchUserChats(
    FetchUserChatsEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final chats = await chatRepository.getUserChats(event.userId);
      emit(ChatsLoaded(chats));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onFetchChatMessages(
    FetchChatMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final messages = await chatRepository.getChatMessages(event.chatId);
      emit(MessagesLoaded(messages));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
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
      emit(MessageSent(message));
    } catch (e) {
      emit(ChatFailure(e.toString()));
    }
  }
}
