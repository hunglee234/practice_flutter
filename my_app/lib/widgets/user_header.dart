import 'package:flutter/material.dart';

class UserHeaderWidget extends StatelessWidget {
  const UserHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        radius: 22,
        backgroundImage: AssetImage("assets/avatar.jpg"), // đổi URL tùy bạn
      ),
      title: const Text(
        "Khắc Hùng",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      subtitle: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          _chip(Icons.lock, "Chỉ mình tôi"),
          _chip(Icons.photo_library, "Album"),
          _chip(Icons.camera_alt_outlined, "Tắt"),
          _chip(Icons.group, "Tắt"),
          _chip(Icons.tag, "Nhãn AI đang tắt"),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.blue),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.blue)),
        ],
      ),
    );
  }
}
