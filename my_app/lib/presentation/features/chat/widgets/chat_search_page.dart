import 'package:flutter/material.dart';

class ChatSearchPage extends StatefulWidget {
  const ChatSearchPage({super.key});

  @override
  State<ChatSearchPage> createState() => _ChatSearchPageState();
}

class _ChatSearchPageState extends State<ChatSearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Tìm kiếm cuộc trò chuyện',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            // TODO: trigger search logic / debounce
          },
        ),
      ),
      body: _buildResult(),
    );
  }

  Widget _buildResult() {
    if (_controller.text.isEmpty) {
      return const Center(child: Text('Nhập từ khóa để tìm kiếm'));
    }

    return ListView.builder(
      itemCount: 10,
      itemBuilder: (_, index) {
        return ListTile(
          leading: CircleAvatar(child: Text('$index')),
          title: Text('Kết quả $index'),
          subtitle: Text('Tin nhắn gần nhất...'),
        );
      },
    );
  }
}
