import 'package:flutter/material.dart';
import 'package:my_app/screens/feed_page.dart';
import 'package:my_app/screens/chat_page.dart';
import 'package:my_app/screens/home_page.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _index = 0;

  final List<Widget> _screens = const [ChatPage(), HomePage(), FeedPage()];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: _screens[_index]),
        BottomNavigationBar(
          currentIndex: _index,
          onTap: (value) => setState(() => _index = value),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Chat"),
            BottomNavigationBarItem(icon: Icon(Icons.feed), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Feed"),
          ],
        ),
      ],
    );
  }
}
