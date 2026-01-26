import 'package:flutter/material.dart';
import 'conversation_tile.dart';
import '../conversation/chat_detail_page.dart';
import '../conversation/models/chat_detail_args.dart';

class ConversationList extends StatelessWidget {
  const ConversationList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        final args = ChatDetailArgs(
          name: "Nguyễn Văn $index",
          avatarUrl: null,
          isOnline: index % 4 == 0,
        );

        return ConversationTile(
          // name: "Nguyễn Văn $index",
          name: args.name,
          lastMessage: "Tin nhắn gần nhất...",
          unreadCount: index % 3 == 0 ? 2 : 0,
          // isOnline: index % 4 == 0,
          // avatarUrl: null,
          isOnline: args.isOnline,
          avatarUrl: args.avatarUrl,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatDetailPage(args: args)),
            );
          },
        );
      },
    );
  }
}
