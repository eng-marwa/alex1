import 'package:alex1/home.dart';
import 'package:flutter/material.dart';

class AlexApp extends StatelessWidget {
  const AlexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Oswald',
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
      ),
   home: MyHomePage(), );
  }
}
