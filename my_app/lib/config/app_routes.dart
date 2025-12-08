import 'package:flutter/material.dart';
import 'package:my_app/main.dart';
import 'package:my_app/screens/feed_page.dart';
import 'package:my_app/screens/chat_page.dart';
import 'package:my_app/screens/home_page.dart';
// import 'package:my_app/screens/second_route.dart';
// import 'package:my_app/screens/third_route.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const MyHomePage(title: 'Helo 123'),
    '/feed': (context) => const FeedPage(),
    '/chat': (context) => const ChatPage(),
  };
}
