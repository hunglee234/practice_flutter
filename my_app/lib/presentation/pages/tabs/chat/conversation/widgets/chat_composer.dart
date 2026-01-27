import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/chat_detail_controller.dart';

class ChatComposer extends StatefulWidget {
  const ChatComposer({super.key});

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.read<ChatDetailController>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onTap: () {
                // đảm bảo tap là bật keyboard
                FocusScope.of(context).requestFocus(focusNode);
              },
              onChanged: (v) => chat.setTyping(v.isNotEmpty),
              decoration: const InputDecoration(
                hintText: 'Aa',
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () {
              chat.sendMessage(controller.text);
              controller.clear();
              chat.setTyping(false);
            },
          ),
        ],
      ),
    );
  }
}
