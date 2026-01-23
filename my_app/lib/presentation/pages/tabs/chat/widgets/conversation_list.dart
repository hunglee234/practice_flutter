import 'package:flutter/material.dart';
import 'conversation_tile.dart';
import '../conversation/chat_detail_page.dart';

class ConversationList extends StatelessWidget {
  const ConversationList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return ConversationTile(
          name: "Nguyễn Văn $index",
          lastMessage: "Tin nhắn gần nhất...",
          unreadCount: index % 3 == 0 ? 2 : 0,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatDetailPage()),
            );
          },
        );
      },
    );
  }
}
