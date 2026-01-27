import 'package:flutter/material.dart';
import '../models/post_feed_type.dart';
import 'post_item.dart';

class PostFeedList extends StatelessWidget {
  const PostFeedList({super.key, required this.type});

  final PostFeedType type;

  @override
  Widget build(BuildContext context) {
    // final posts = _mockPosts(type);
    final count = _mockCount(type);

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: count,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, _) {
        return const PostItem();
      },
    );
  }

  // List<String> _mockPosts(PostFeedType type) {
  //   switch (type) {
  //     case PostFeedType.following:
  //       return List.generate(5, (i) => 'Following $i');
  //     case PostFeedType.mine:
  //       return List.generate(3, (i) => 'Mine $i');
  //     default:
  //       return List.generate(10, (i) => 'All $i');
  //   }
  // }
  int _mockCount(PostFeedType type) {
    switch (type) {
      case PostFeedType.following:
        return 5;
      case PostFeedType.mine:
        return 3;
      default:
        return 10;
    }
  }
}
