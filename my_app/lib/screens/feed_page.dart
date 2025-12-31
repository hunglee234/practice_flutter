import 'package:flutter/material.dart';
import '../widgets/feed_list.dart';
import '../widgets/status_composer.dart';
import '../widgets/story_section.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: const [
          StatusComposer(),
          Divider(height: 10, thickness: 8, color: Color(0xFFF0F2F5)),
          StorySection(),
          Divider(height: 10, thickness: 8, color: Color(0xFFF0F2F5)),
          FeedList(),
        ],
      ),
    );
  }
}
