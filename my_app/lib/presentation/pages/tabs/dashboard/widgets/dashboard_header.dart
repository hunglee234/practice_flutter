import 'package:flutter/material.dart';
// import 'chat_search_page.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        // border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Text(
            'Trang chủ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const Spacer(),

          /// Nút soạn tin nhắn
          _IconButton(
            icon: Icons.newspaper,
            onTap: () {
              // TODO: mở màn tạo cuộc chat mới
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (_) => const ChatSearchPage()),
              // );
            },
          ),

          const SizedBox(width: 8),

          /// Logo Facebook bên phải
          _IconButton(
            icon: Icons.settings,
            onTap: () {
              // TODO: mở Facebook / profile
            },
          ),
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
