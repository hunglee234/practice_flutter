import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/chat_detail_controller.dart';
import 'message_bubble.dart';
import 'typing_indicator.dart';
import 'chat_avatar.dart';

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

        final isMe = msg.isMe;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: isMe
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              if (!isMe) ...[
                ChatAvatar(
                  avatarUrl: msg.senderAvatarUrl,
                  name: msg.senderName,
                ),
                const SizedBox(width: 6),
              ],
              // Bubble
              MessageBubble(message: msg),
              if (isMe) ...[
                const SizedBox(width: 6),
                ChatAvatar(
                  avatarUrl: msg.senderAvatarUrl,
                  name: msg.senderName,
                ),
              ],
            ],
          ),
        );
        // return MessageBubble(message: msg);
      },
    );
  }
}
