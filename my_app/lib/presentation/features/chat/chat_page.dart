import 'package:flutter/material.dart';
import 'widgets/chat_search_bar.dart';
import 'widgets/conversation_list.dart';
import 'widgets/chat_list_header.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: const SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            ChatListHeader(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: ChatSearchBar(),
            ),
            Expanded(child: ConversationList()),
          ],
        ),
      ),
    );
  }
}
