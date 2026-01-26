import 'package:flutter/material.dart';
import '../models/chat_detail_args.dart';
import 'chat_settings_page.dart';

class ChatDetailAppBar extends StatelessWidget {
  final ChatDetailArgs args;

  const ChatDetailAppBar({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          // const CircleAvatar(radius: 18),
          /// Avatar + online
          Stack(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      fullscreenDialog: true, // iOS-style
                      builder: (_) => const ChatSettingsPage(),
                    ),
                  );
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: args.avatarUrl != null
                      ? NetworkImage(args.avatarUrl!)
                      : null,
                  child: args.avatarUrl == null
                      ? Text(
                          args.name.characters.first.toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      : null,
                ),
              ),
              // CircleAvatar(
              //   radius: 18,
              //   backgroundImage: args.avatarUrl != null
              //       ? NetworkImage(args.avatarUrl!)
              //       : null,
              //   child: args.avatarUrl == null
              //       ? Text(
              //           args.name.characters.first.toUpperCase(),
              //           style: const TextStyle(fontWeight: FontWeight.bold),
              //         )
              //       : null,
              // ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: args.isOnline ? Colors.green : Colors.grey,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          // const Expanded(
          //   child: Text(
          //     'Nguyễn Văn A',
          //     style: TextStyle(fontWeight: FontWeight.w600),
          //   ),
          // ),
          Expanded(
            child: Text(
              args.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(icon: const Icon(Icons.call), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
    );
  }
}
