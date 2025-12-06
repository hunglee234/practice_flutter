import 'package:flutter/material.dart';
import '../widgets/post_widget.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: 5,
      itemBuilder: (context, index) {
        return PostWidget(
          avatarUrl: "https://i.pravatar.cc/150?img=${index + 3}",
          username: "User $index",
          timeAgo: "${index + 1}h ago",
          content:
              "Đây là nội dung bài viết số $index. Flutter UI rất đẹp và dễ tùy chỉnh.",
          imageUrl: "https://picsum.photos/500/300?random=$index",
        );
      },
    );
  }
}
