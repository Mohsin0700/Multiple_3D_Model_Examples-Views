import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki7 extends StatefulWidget {
  const Maki7({super.key});

  @override
  State<Maki7> createState() => _Maki7State();
}

class _Maki7State extends State<Maki7> {
  double _rotX = -0.1;
  double _rotY = 0.1;

  Matrix4 _perspective() {
    final m = Matrix4.identity();
    m.setEntry(3, 2, 0.0025);
    return m;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width * 0.95;
    final height = width * 2.1;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1C),
      body: Center(
        child: GestureDetector(
          onPanUpdate: (d) {
            setState(() {
              _rotY += d.delta.dx * 0.002;
              _rotX -= d.delta.dy * 0.002;
            });
          },
          child: Transform(
            transform:
                _perspective()
                  ..rotateX(_rotX)
                  ..rotateY(_rotY)
                  ..translate(0.0, 0.0, 40),
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glass Panel
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.6),
                            blurRadius: 30,
                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Floating Model on Top
                Positioned(
                  top: height * 0.15,
                  child: PhysicalModel(
                    color: Colors.transparent,
                    shadowColor: Colors.black87,
                    elevation: 30,
                    borderRadius: BorderRadius.circular(25),
                    child: SizedBox(
                      width: width * 1.8,
                      height: width * 1.8,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: ModelViewer(
                          src: 'assets/models/mari.glb',
                          autoPlay: true,
                          cameraControls: true,
                          backgroundColor: Colors.transparent,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
