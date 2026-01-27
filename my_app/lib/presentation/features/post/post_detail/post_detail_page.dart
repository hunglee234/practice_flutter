import 'package:flutter/material.dart';
import 'widgets/post_header.dart';
import 'widgets/post_cover.dart';
import 'widgets/post_summary.dart';
import 'widgets/post_meta.dart';

class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const PostHeader(),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const PostCover(),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const PostSummary(),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const PostMeta(),
          ],
        ),
      ),
    );
  }
}
