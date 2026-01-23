import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class ChatDetailController extends ChangeNotifier {
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  List<ChatMessage> get messages => _messages;
  bool get isTyping => _isTyping;

  ChatDetailController() {
    _seedMock();
  }

  void _seedMock() {
    for (int i = 0; i < 10; i++) {
      _messages.add(
        ChatMessage(
          id: '$i',
          text: i.isEven ? 'Tin nhắn của tôi $i' : 'Tin nhắn của bạn $i',
          isMe: i.isEven,
          createdAt: DateTime.now().subtract(Duration(minutes: i)),
          status: MessageStatus.seen,
        ),
      );
    }
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    _messages.insert(
      0,
      ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        isMe: true,
        createdAt: DateTime.now(),
        status: MessageStatus.sent,
      ),
    );

    notifyListeners();
  }

  void setTyping(bool value) {
    _isTyping = value;
    notifyListeners();
  }
}
