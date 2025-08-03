import 'package:flutter/material.dart';
import 'package:maki/home.dart';
// import 'package:maki/threejs1.dart';
// the GLTFLoader is in the jsm subpackage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
      // Threejs1()
    );
  }
}
