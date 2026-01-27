import 'package:flutter/material.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _OptionChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _OptionChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(avatar: Icon(icon, size: 18), label: Text(label)),
    );
  }
}

class _BottomAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _BottomAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 26),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _PrivacyChip extends StatelessWidget {
  final String label;

  const _PrivacyChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: const Icon(Icons.lock, size: 16), label: Text(label));
  }
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController controller = TextEditingController();

  bool get canPost => controller.text.trim().isNotEmpty;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.5,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Bài viết mới',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // User header
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const CircleAvatar(radius: 20, backgroundColor: Colors.grey),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Khắc Hùng',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Options chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: const [
                  _OptionChip(icon: Icons.music_note, label: 'Nhạc'),
                  _OptionChip(icon: Icons.group, label: 'Mọi người'),
                  _OptionChip(icon: Icons.location_on, label: 'Vị trí'),
                  _OptionChip(icon: Icons.emoji_emotions, label: 'Cảm xúc'),
                ],
              ),
            ),

            // Text input
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: controller,
                  maxLines: null,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Bạn đang nghĩ gì?',
                    border: InputBorder.none,
                  ),
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),

            // Bottom actions
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _BottomAction(
                        icon: Icons.photo_library,
                        label: 'Thư viện',
                      ),
                      _BottomAction(icon: Icons.gif_box, label: 'File GIF'),
                      _BottomAction(icon: Icons.star, label: 'Sự kiện'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _PrivacyChip(label: 'Chỉ mình tôi'),
                      const SizedBox(width: 8),
                      _PrivacyChip(label: 'Tắt'),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: canPost ? _submitPost : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: canPost
                              ? Colors.blue
                              : Colors.grey.shade300,
                        ),
                        child: const Text('Đăng'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submitPost() {
    final content = controller.text.trim();
    if (content.isEmpty) return;

    // TODO: call API tạo post
    debugPrint('Post: $content');

    Navigator.pop(context);
  }
}
