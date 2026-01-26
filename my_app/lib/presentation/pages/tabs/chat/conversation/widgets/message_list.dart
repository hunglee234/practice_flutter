import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/chat_detail_controller.dart';
import 'message_bubble.dart';
import 'typing_indicator.dart';

class MessageList extends StatelessWidget {
  const MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatDetailController>();

    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.all(12),
      itemCount: controller.messages.length + (controller.isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (controller.isTyping && index == 0) {
          return const TypingIndicator();
        }

        final msg =
            controller.messages[controller.isTyping ? index - 1 : index];

        return MessageBubble(message: msg);
      },
    );
  }
}
