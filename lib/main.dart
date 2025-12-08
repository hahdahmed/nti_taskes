import 'package:flutter/material.dart';
// import 'package:masar_app/home1.dart';
import 'package:masar_app/home_screen%20.dart';
// import 'package:masar_app/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}
