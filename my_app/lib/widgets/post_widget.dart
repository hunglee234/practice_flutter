import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  final String avatarUrl;
  final String username;
  final String timeAgo;
  final String content;
  final String? imageUrl;

  const PostWidget({
    super.key,
    required this.avatarUrl,
    required this.username,
    required this.timeAgo,
    required this.content,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// --- HEADER ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(avatarUrl),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          timeAgo,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.public,
                          size: 14,
                          color: Colors.grey.shade600,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                Icon(Icons.more_horiz, color: Colors.grey.shade700),
              ],
            ),
          ),

          /// --- CONTENT ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(content, style: const TextStyle(fontSize: 15)),
          ),

          const SizedBox(height: 8),

          /// --- IMAGE ---
          if (imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),

          const SizedBox(height: 10),

          /// --- LIKE + COMMENT COUNT ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(Icons.thumb_up, size: 16, color: Colors.blue),
                const SizedBox(width: 4),
                Text("120", style: TextStyle(color: Colors.grey.shade700)),
                const Spacer(),
                Text(
                  "45 Comments",
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          Divider(height: 1, color: Colors.grey.shade300),

          /// --- ACTION BUTTONS ---
          Row(
            children: [
              _actionButton(Icons.thumb_up_alt_outlined, "Like"),
              _actionButton(Icons.chat_bubble_outline, "Comment"),
              _actionButton(Icons.share_outlined, "Share"),
            ],
          ),

          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return Expanded(
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 20, color: Colors.grey.shade800),
        label: Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
        ),
      ),
    );
  }
}
