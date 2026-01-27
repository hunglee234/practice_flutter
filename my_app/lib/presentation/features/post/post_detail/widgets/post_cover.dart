import 'package:flutter/material.dart';

class PostCover extends StatelessWidget {
  const PostCover({super.key});

  @override
  Widget build(BuildContext context) {
    const imageUrl = 'https://picsum.photos/600/900';

    return Container(
      width: 180,
      height: 260,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(imageUrl, fit: BoxFit.cover),
      ),
    );
  }
}
