import 'package:flutter/foundation.dart';

import '../models/message.dart';
import '../services/message_service.dart';
import '../utils/format.dart';

class ChatProvider extends ChangeNotifier {
  final String currentUser = 'yo';

  List<Message> messages = [];
  bool loading = true;
  String error = '';

  Future<void> loadMessages() async {
    try {
      messages = await MessageService.getMessages();
      error = '';
    } catch (e) {
      error = errorMessage(e);
    }
    loading = false;
    notifyListeners();
  }

  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final newMessage = Message(
      text: trimmed,
      sender: currentUser,
      createdAt: DateTime.now(),
    );

    try {
      final saved = await MessageService.sendMessage(newMessage);
      messages.add(saved);
      error = '';
    } catch (e) {
      error = errorMessage(e);
    }
    notifyListeners();
  }
}