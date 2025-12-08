import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_app/config/app_routes.dart';
import 'package:my_app/widgets/search_button.dart';
import 'package:my_app/screens/chat_page.dart';
import 'package:my_app/widgets/app_drawer.dart';
import 'package:my_app/widgets/bottom_nav.dart';

// The main function is the entry point of the application
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final appTitle = 'Flutter App Demo';
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      initialRoute: '/',
      routes: AppRoutes.routes,
      // home: MyHomePage(title: appTitle),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(widget.title),
        // widgets[]
        actions: <Widget>[
          SearchButton(
            items: [
              "Apple",
              "Banana",
              "Mango",
              "Pear",
              "Watermelons",
              "Blueberries",
              "Pineapples",
              "Strawberries",
            ],
          ),
          IconButton(
            icon: const Icon(Icons.comment),
            tooltip: 'Comment Icon',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Setting Icon',
            onPressed: () {},
          ),
        ],
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
        elevation: 50.0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              tooltip: 'Menu Icon',
              // onPressed: () {
              //   Scaffold.of(context).openDrawer();
              // },
              onPressed: () {
                _scaffoldKey.currentState!.openDrawer(); // 🔥 mở drawer
              },
            );
          },
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: const BottomNav(),
    );
  }
}
