import 'package:flutter/material.dart';

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDanger;

  const _SettingItem({
    required this.icon,
    required this.label,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDanger ? Colors.red : Colors.black;

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      trailing: isDanger
          ? null
          : const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey.shade200,
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _UserHeader extends StatelessWidget {
  const _UserHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
            ),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Sarah Mitchell',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _QuickAction(icon: Icons.person_outline, label: 'Trang cá nhân'),
            SizedBox(width: 32),
            _QuickAction(
              icon: Icons.notifications_off_outlined,
              label: 'Tắt thông báo',
            ),
          ],
        ),
      ],
    );
  }
}

class ChatSettingsPage extends StatelessWidget {
  const ChatSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Chi tiết', style: TextStyle(color: Colors.black)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _UserHeader(),
            SizedBox(height: 24),
            _Section(
              title: 'Tuỳ chỉnh',
              children: [
                _SettingItem(icon: Icons.color_lens_outlined, label: 'Chủ đề'),
                _SettingItem(icon: Icons.text_fields, label: 'Biệt danh'),
                _SettingItem(
                  icon: Icons.image_outlined,
                  label: 'Xem file phương tiện, file và liên kết',
                ),
                _SettingItem(
                  icon: Icons.push_pin_outlined,
                  label: 'Tin nhắn đã ghim',
                ),
              ],
            ),
            SizedBox(height: 24),
            _Section(
              title: 'Quyền riêng tư và bảo mật',
              children: [
                _SettingItem(icon: Icons.block, label: 'Chặn'),
                _SettingItem(icon: Icons.report_outlined, label: 'Báo cáo'),
                _SettingItem(
                  icon: Icons.delete,
                  label: 'Xoá đoạn chat',
                  isDanger: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
