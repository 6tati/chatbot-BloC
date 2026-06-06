import 'package:bloc/bloc.dart';
import 'package:dwm_bot/model/chabot.model.dart';
import 'package:dwm_bot/repository/chatbot.repository.dart';

abstract class ChatBotEvent {}

class AskLLMEvent extends ChatBotEvent {
  final String question;

  AskLLMEvent({required this.question});
}



abstract class ChatBotState {
  final List<Message> messages;

  ChatBotState({required this.messages});
}

class ChatBotPendingState extends ChatBotState {
  ChatBotPendingState({required super.messages});
}

class ChatBotSuccessState extends ChatBotState {
  ChatBotSuccessState({required super.messages});
}

class ChatBotErrState extends ChatBotState {
  final String errorMessage;
  ChatBotErrState({required super.messages, required this.errorMessage});
}

class ChatBotInitialState extends ChatBotState {
  ChatBotInitialState()
    : super(
        messages: [
          Message(messages: "Hello", type: "user"),
          Message(messages: "How Can I Help you", type: "assistant"),
        ],
      );
}

class ChatBotBloc extends Bloc<ChatBotEvent, ChatBotState> {
  final ChatBotRepository chatbotrepository = ChatBotRepository();
  late ChatBotEvent lastEvent;
  ChatBotBloc() : super(ChatBotInitialState()) {
    on((AskLLMEvent event, emit) async {
      print("AskLLMEvent Occured");
      lastEvent = event;

      List<Message> currentMessages = state.messages;
      emit(ChatBotPendingState(messages: state.messages));
      currentMessages.add(Message(messages: event.question, type: "user"));
      try {
        Message responseMessage= await chatbotrepository.askLargeLanguageModel(
          event.question,
        );
        
        currentMessages.add(responseMessage);
        emit(ChatBotSuccessState(messages: currentMessages));
      } on Exception catch (e) {
        // TODO
        emit(ChatBotErrState(messages: state.messages, errorMessage: e.toString()));
      }
    });

  }
}
