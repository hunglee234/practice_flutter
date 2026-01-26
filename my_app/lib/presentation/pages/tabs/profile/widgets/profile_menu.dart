import 'package:flutter/material.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _MenuItem(icon: Icons.people, title: 'Bạn bè'),
        _MenuItem(icon: Icons.photo_library, title: 'Ảnh'),
        _MenuItem(icon: Icons.video_library, title: 'Video'),
        _MenuItem(icon: Icons.bookmark, title: 'Đã lưu'),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _MenuItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
