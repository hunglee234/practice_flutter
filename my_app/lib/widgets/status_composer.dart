import 'package:flutter/material.dart';
import 'package:my_app/screens/post_create_page.dart';

class StatusComposer extends StatelessWidget {
  const StatusComposer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=10",
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PostCreateScreen(),
                      ), // màn hình tạo bài viết
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F5),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Text(
                      "Bạn đang nghĩ gì?",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              StatusButton(icon: Icons.photo, label: "Ảnh"),
              StatusButton(icon: Icons.videocam, label: "Video"),
              StatusButton(icon: Icons.location_on, label: "Check in"),
            ],
          ),
        ],
      ),
    );
  }
}

class StatusButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const StatusButton({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.green),
      label: Text(label, style: const TextStyle(color: Colors.black87)),
    );
  }
}
