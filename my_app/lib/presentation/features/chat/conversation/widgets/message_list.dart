import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controller/chat_detail_controller.dart';

import 'message_bubble.dart';
import 'typing_indicator.dart';
import 'chat_avatar.dart';
import 'message_context_menu.dart';
import '../models/chat_message.dart';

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
              // MessageBubble(message: msg),
              GestureDetector(
                onLongPress: () {
                  showMessageContextMenu(
                    context: context,
                    message: msg,
                    isMe: isMe,
                    onAction: _handleMenuAction,
                  );
                },
                child: MessageBubble(message: msg),
              ),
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
      },
    );
  }
}

void _handleMenuAction(String action, ChatMessage message) {
  switch (action) {
    case 'reply':
      // TODO: set reply state
      break;

    case 'copy':
      Clipboard.setData(ClipboardData(text: message.text));
      break;

    case 'pin':
      // TODO: pin message
      break;

    case 'forward':
      // TODO: navigate forward screen
      break;

    case 'delete':
      // TODO: confirm + delete
      break;
  }
}
