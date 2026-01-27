import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controller/chat_detail_controller.dart';
import 'models/chat_detail_args.dart';
import 'widgets/chat_detail_app_bar.dart';
import 'widgets/message_list.dart';
import 'widgets/chat_composer.dart';

class ChatDetailPage extends StatelessWidget {
  final ChatDetailArgs args;
  const ChatDetailPage({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatDetailController(args),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              ChatDetailAppBar(args: args),
              Expanded(child: MessageList()),
              ChatComposer(),
            ],
          ),
        ),
      ),
    );
  }
}
