import 'package:flutter/material.dart';
import 'create_post_page.dart';

class ProfilePostComposer extends StatefulWidget {
  const ProfilePostComposer({super.key});

  @override
  State<ProfilePostComposer> createState() => _ProfilePostComposerState();
}

class _ProfilePostComposerState extends State<ProfilePostComposer> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _submitPost() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    // TODO: call API tạo bài viết
    debugPrint('Post content: $text');

    controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        // border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(radius: 20),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  readOnly: true,
                  showCursor: false,
                  controller: controller,
                  minLines: 1,
                  maxLines: 4,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CreatePostPage()),
                    );
                  },
                  decoration: InputDecoration(
                    hintText: 'Bạn đang nghĩ gì?',
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // const SizedBox(height: 8),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Row(
          //       children: const [
          //         Icon(Icons.image, size: 20, color: Colors.green),
          //         SizedBox(width: 12),
          //         Icon(Icons.videocam, size: 20, color: Colors.red),
          //         SizedBox(width: 12),
          //         Icon(Icons.emoji_emotions, size: 20, color: Colors.orange),
          //       ],
          //     ),
          //     ElevatedButton(onPressed: _submitPost, child: const Text('Đăng')),
          //   ],
          // ),
        ],
      ),
    );
  }
}
