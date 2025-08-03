import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki8 extends StatefulWidget {
  const Maki8({super.key});

  @override
  State<Maki8> createState() => _Maki8State();
}

class _Maki8State extends State<Maki8> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          // color: Colors.yellow,
          image: DecorationImage(image: AssetImage("assets/images/bg.png")),
        ),
        child: Center(
          child: Container(
            margin: EdgeInsets.only(bottom: 200),
            height: 400,
            width: 200,
            // color: Colors.red,
            child: ModelViewer(
              src: 'assets/models/mari.glb',
              autoPlay: true,
              cameraControls: true,
            ),
          ),
        ),
      ),
    );
  }
}
