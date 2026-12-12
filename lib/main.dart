import 'package:flutter/material.dart';
import 'package:my_app/Screens/task.dart';
import 'package:my_app/Screens/home_screan.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScrean(),
      routes: {'/task': (context) => Task()},
    );
  }
}
