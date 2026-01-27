import 'package:flutter/material.dart';
import '../../post/models/post_feed_type.dart';
import '../../post/post_feed/post_list.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Material(
            color: Colors.white,
            child: TabBar(
              dividerColor: Colors.transparent,
              labelColor: const Color(0xFF2563EB), // xanh đậm
              unselectedLabelColor: Colors.grey,

              labelStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(color: Color(0xFF2563EB), width: 3),
                insets: EdgeInsets.symmetric(horizontal: 24),
              ),
              tabs: [
                Tab(text: 'Tất cả'),
                Tab(text: 'Theo dõi'),
                Tab(text: 'Của tôi'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                PostFeedList(type: PostFeedType.all),
                PostFeedList(type: PostFeedType.following),
                PostFeedList(type: PostFeedType.mine),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
