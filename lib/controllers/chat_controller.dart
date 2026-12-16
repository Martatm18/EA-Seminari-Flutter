import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../providers/chat_provider.dart';

class ChatController extends GetxController {
  final textCtrl = TextEditingController();
  final messageText = ''.obs;

  bool get isEmpty => messageText.value.trim().isEmpty;

  void onTextChanged(String value) {
    messageText.value = value;
  }

  Future<void> sendMessage(BuildContext context) async {
    if (isEmpty) return;

    final textToSend = messageText.value;
    textCtrl.clear();
    messageText.value = '';

    await Provider.of<ChatProvider>(context, listen: false).send(textToSend);
  }

  @override
  void onClose() {
    textCtrl.dispose();
    super.onClose();
  }
}