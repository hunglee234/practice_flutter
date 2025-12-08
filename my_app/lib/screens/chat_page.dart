import 'package:flutter/material.dart';
import 'package:my_app/widgets/chat_item.dart';
import 'package:my_app/screens/chat_detail_page.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<Map<String, dynamic>> chats = const [
    {
      "name": "Nguyễn Văn A",
      "last": "Hôm nay đi chơi không?",
      "avatar": "https://i.pravatar.cc/300?img=5",
      "time": "09:45",
      "isOnline": false,
    },
    {
      "name": "Trần B",
      "last": "Ok nhé!",
      "avatar": "https://i.pravatar.cc/300?img=4",
      "time": "08:10",
      "isOnline": false,
    },
    {
      "name": "Minh C",
      "last": "Đã gửi ảnh rồi",
      "avatar": "https://i.pravatar.cc/300?img=2",
      "time": "Hôm qua",
      "isOnline": true,
    },
    {
      "name": "Nguyễn Văn A",
      "last": "Hôm nay đi chơi không?",
      "avatar": "https://i.pravatar.cc/300?img=5",
      "time": "09:45",
      "isOnline": true,
    },
    {
      "name": "Trần B",
      "last": "Ok nhé!",
      "avatar": "https://i.pravatar.cc/300?img=4",
      "time": "08:10",
      "isOnline": true,
    },
    {
      "name": "Minh C",
      "last": "Đã gửi ảnh rồi",
      "avatar": "https://i.pravatar.cc/300?img=2",
      "time": "Hôm qua",
      "isOnline": true,
    },
    {
      "name": "Nguyễn Văn A",
      "last": "Hôm nay đi chơi không?",
      "avatar": "https://i.pravatar.cc/300?img=5",
      "time": "09:45",
      "isOnline": false,
    },
    {
      "name": "Trần B",
      "last": "Ok nhé!",
      "avatar": "https://i.pravatar.cc/300?img=4",
      "time": "08:10",
      "isOnline": false,
    },
    {
      "name": "Minh C",
      "last": "Đã gửi ảnh rồi",
      "avatar": "https://i.pravatar.cc/300?img=2",
      "time": "Hôm qua",
      "isOnline": false,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final c = chats[index];
        return ChatItem(
          name: c["name"]!,
          lastMessage: c["last"]!,
          avatarUrl: c["avatar"]!,
          time: c["time"]!,
          isOnline: c["isOnline"] ?? false,
          onTap: () {
            // print("======== CLICKED ========");
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ChatDetailPage(name: c["name"]!, avatarUrl: c["avatar"]!),
              ),
            );
          },
        );
      },
    );
  }
}
