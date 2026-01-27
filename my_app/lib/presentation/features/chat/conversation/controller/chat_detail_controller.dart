import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../models/chat_detail_args.dart';

class ChatDetailController extends ChangeNotifier {
  final ChatDetailArgs args;
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  List<ChatMessage> get messages => _messages;
  bool get isTyping => _isTyping;

  ChatDetailController(this.args) {
    _seedMock();
  }

  void _seedMock() {
    for (int i = 0; i < 10; i++) {
      final isMe = i.isEven;
      _messages.add(
        ChatMessage(
          id: '$i',
          text: i.isEven
              ? 'Tin nhắn của tôi $i'
              : 'Tin nhắn của ${args.name} $i',
          isMe: i.isEven,
          senderName: isMe ? 'Tôi' : args.name,
          senderAvatarUrl: isMe ? null : args.avatarUrl,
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
        senderName: 'Tôi',
        senderAvatarUrl: null,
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
