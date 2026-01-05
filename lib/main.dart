import 'package:flutter/material.dart';
import 'package:flutter_animations/animations/implicit/animated_box.dart';
// import 'package:flutter_animations/animations/implicit/animated_container.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: AnimatedBoxDemo(),
      ),
    );
  }
}
