import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki10 extends StatefulWidget {
  const Maki10({super.key});

  @override
  State<Maki10> createState() => _Maki10State();
}

class _Maki10State extends State<Maki10> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          // color: Colors.yellow,
          image: DecorationImage(image: AssetImage("assets/images/kami.png")),
        ),
        child: Center(
          child: ModelViewer(
            src: 'assets/models/mari.glb',
            autoPlay: true,
            cameraControls: true,
          ),
        ),
      ),
    );
  }
}
