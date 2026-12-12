import 'package:flutter/material.dart';
import 'package:my_app/Screens/home_screan.dart';
import 'package:my_app/Screens/task.dart';

class Routes extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {'/': (context) => HomeScrean(), '/task': (context) => Task()},
    );
  }
}
