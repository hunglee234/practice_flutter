import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controller/chat_detail_controller.dart';
import 'widgets/chat_detail_app_bar.dart';
import 'widgets/message_list.dart';
import 'widgets/chat_composer.dart';

class ChatDetailPage extends StatelessWidget {
  const ChatDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatDetailController(),
      child: const Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ChatDetailAppBar(),
              Expanded(child: MessageList()),
              ChatComposer(),
            ],
          ),
        ),
      ),
    );
  }
}
