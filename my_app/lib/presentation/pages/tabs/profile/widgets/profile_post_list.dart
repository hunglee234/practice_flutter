import 'package:flutter/material.dart';

class ProfilePostList extends StatelessWidget {
  const ProfilePostList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return _PostItem(index: index);
      },
    );
  }
}

class _PostItem extends StatelessWidget {
  final int index;
  const _PostItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              CircleAvatar(radius: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Nguyễn Văn A',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text('2 giờ', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Đây là nội dung bài viết cá nhân...',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.thumb_up_alt_outlined, size: 20),
              Icon(Icons.comment_outlined, size: 20),
              Icon(Icons.share_outlined, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}
