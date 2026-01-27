import 'package:flutter/material.dart';
import '../../widgets/bottom_nav.dart';
import '../tabs/dashboard/dashboard_page.dart';
import '../tabs/chat/chat_page.dart';
import '../tabs/profile/profile_page.dart';
import '../tabs/noti/noti_page.dart';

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
