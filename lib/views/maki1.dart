import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki1 extends StatefulWidget {
  const Maki1({super.key});

  @override
  State<Maki1> createState() => _Maki1State();
}

class _Maki1State extends State<Maki1> {
  @override
  Widget build(BuildContext context) {
    final double frameSize = 250;

    return Scaffold(
      appBar: AppBar(
        title: Text("3D Pop‑Out Demo"),
        backgroundColor: Colors.red[200],
      ),
      backgroundColor: Colors.grey[50],
      body: Center(
        child: UnconstrainedBox(
          // ① parent ki constraints hata dega
          child: Stack(
            clipBehavior: Clip.none, // ② Stack ke overflow ko allow karega
            children: [
              // 1) Grey frame
              Container(
                width: frameSize,
                height: frameSize,
                color: Colors.grey[300],
              ),

              // 2) Bahar nikalti ModelViewer
              Positioned(
                top: -frameSize * 0.25, // 25% upar bahar
                left: -frameSize * 0.25, // 25% left bahar
                child: Transform.scale(
                  scale: 1.5, // 50% bara karke pop‑out effect
                  alignment: Alignment.topLeft, // scale origin set kare
                  child: Container(
                    width: frameSize,
                    height: frameSize,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 30,
                          spreadRadius: 8,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: ModelViewer(
                        src: 'assets/models/mari.glb',
                        backgroundColor: Colors.grey[300]!,
                        autoPlay: true,
                        cameraControls: true,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
