import 'package:flutter/material.dart';
import '../../shared_widgets/bottom_nav.dart';
import '../../features/dashboard/dashboard_page.dart';
import '../../features/chat/chat_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/noti/noti_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final _pages = const [DashboardPage(), ChatPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onChanged: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
