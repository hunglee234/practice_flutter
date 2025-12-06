import 'package:flutter/material.dart';
import 'package:my_app/screens/feed_page.dart';

class HungHomePage extends StatefulWidget {
  const HungHomePage({super.key});

  @override
  State<HungHomePage> createState() => _HungHomePageState();
}

class _HungHomePageState extends State<HungHomePage> {
  @override
  Widget build(BuildContext context) {
    return const FeedPage();
  }
}
