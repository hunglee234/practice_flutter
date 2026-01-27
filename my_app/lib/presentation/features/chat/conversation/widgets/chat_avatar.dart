import 'package:flutter/material.dart';

class ChatAvatar extends StatelessWidget {
  final String? avatarUrl;
  final String name;
  final double radius;

  const ChatAvatar({
    super.key,
    this.avatarUrl,
    required this.name,
    this.radius = 16,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: avatarUrl != null && avatarUrl!.isNotEmpty
          ? NetworkImage(avatarUrl!)
          : null,
      backgroundColor: Colors.grey.shade300,
      child: avatarUrl == null || avatarUrl!.isEmpty
          ? Text(
              name.characters.first.toUpperCase(),
              style: TextStyle(
                fontSize: radius * 0.75,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
          : null,
    );
  }
}
