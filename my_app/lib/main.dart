import 'package:flutter/material.dart';
import 'package:my_app/screens/login_page.dart';
// import 'package:my_app/screens/home_page.dart';
import 'package:my_app/screens/feed_page.dart';

// The main function is the entry point of the application
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final appTitle = 'Flutter App Demo';
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: ThemeMode.light,
      title: appTitle,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.purple),
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => const LoginPage(),
        "/feed": (context) => const FeedPage(),
      },
    );
  }
}
