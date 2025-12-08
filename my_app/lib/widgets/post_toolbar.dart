import 'package:flutter/material.dart';

class PostToolbarWidget extends StatelessWidget {
  const PostToolbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.image, size: 28),
          Icon(Icons.person_add, size: 28),
          Icon(Icons.emoji_emotions_outlined, size: 28),
          Icon(Icons.location_on, size: 28),
          Icon(Icons.videocam_rounded, size: 28),
          Icon(Icons.text_fields, size: 28),
          Icon(Icons.tag, size: 28),
        ],
      ),
    );
  }
}
