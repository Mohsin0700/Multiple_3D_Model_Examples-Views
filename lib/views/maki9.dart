import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki9 extends StatefulWidget {
  const Maki9({super.key});

  @override
  State<Maki9> createState() => _Maki9State();
}

class _Maki9State extends State<Maki9> {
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
