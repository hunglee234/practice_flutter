import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/chat_message.dart';

/// =======================
/// Message Context Menu
/// =======================

Future<void> showMessageContextMenu({
  required BuildContext context,
  required ChatMessage message,
  required bool isMe,
  required void Function(String action, ChatMessage message) onAction,
}) async {
  final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

  final result = await showMenu<String>(
    context: context,
    position: RelativeRect.fromLTRB(
      overlay.size.width / 2,
      overlay.size.height / 2,
      overlay.size.width / 2,
      overlay.size.height / 2,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    items: [
      _menuItem(value: 'reply', icon: Icons.reply, text: 'Trả lời'),
      _menuItem(value: 'copy', icon: Icons.copy, text: 'Sao chép'),
      _menuItem(
        value: 'pin',
        icon: Icons.push_pin_outlined,
        text: 'Ghim tin nhắn',
      ),
      _menuItem(value: 'forward', icon: Icons.forward, text: 'Chuyển tiếp'),
      const PopupMenuDivider(),
      _menuItem(
        value: 'delete',
        icon: Icons.delete,
        text: 'Xoá',
        color: Colors.red,
      ),
    ],
  );

  if (result == null) return;

  // action callback cho widget cha xử lý
  onAction(result, message);
}

/// =======================
/// Menu Item Builder
/// =======================

PopupMenuItem<String> _menuItem({
  required String value,
  required IconData icon,
  required String text,
  Color? color,
}) {
  return PopupMenuItem(
    value: value,
    child: Row(
      children: [
        Icon(icon, size: 20, color: color ?? Colors.black87),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(color: color ?? Colors.black87, fontSize: 14),
        ),
      ],
    ),
  );
}
