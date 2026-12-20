import 'package:burning_man_app/features/chat/data/chat_repository.dart';
import 'package:flutter/foundation.dart';

class ChatViewModel extends ChangeNotifier {
  ChatViewModel(this.repository);

  final ChatRepository repository;
  final List<Map<String, String?>> messages = [];
  bool isTyping = false;
  String? errorMessage;

  Future<void> sendMessage(String message) async {
    messages.add({'text': message, 'type': 'user'});
    isTyping = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await repository.sendMessage(message);
      messages.add({'text': response, 'type': 'bot'});
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isTyping = false;
      notifyListeners();
    }
  }
}

