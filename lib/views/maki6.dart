import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Maki6 extends StatefulWidget {
  const Maki6({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _Maki6State createState() => _Maki6State();
}

class _Maki6State extends State<Maki6> with SingleTickerProviderStateMixin {
  // rotation values for interactive parallax
  double _rotX = -0.15;
  double _rotY = 0.1;

  // scale animation
  late final AnimationController _ctrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _scaleAnim = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Matrix4 _buildPerspective() {
    final m = Matrix4.identity();
    m.setEntry(3, 2, 0.003); // push depth
    return m;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final frameSize = size.width * 0.8;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1) Spotlight gradient background
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.5),
                radius: 1.5,
                colors: [Colors.grey.shade900, Colors.black],
              ),
            ),
          ),

          // 2) Subtle backdrop blur
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
              child: Container(color: Colors.transparent),
            ),
          ),

          // 3) Dark “screen” panel
          Container(
            width: size.width,
            height: size.height,
            color: Colors.grey.shade900,
          ),

          // 4) Frame border
          Positioned(
            top: (size.height - frameSize) / 2,
            left: (size.width - frameSize) / 2,
            child: Container(
              width: frameSize,
              height: frameSize,
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                border: Border.all(color: Colors.white, width: 4),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // 5) Interactive, animated, “popped‑out” model
          Center(
            child: GestureDetector(
              onPanUpdate:
                  (d) => setState(() {
                    _rotY += d.delta.dx * 0.002;
                    _rotX -= d.delta.dy * 0.002;
                  }),
              child: AnimatedBuilder(
                animation: _scaleAnim,
                builder: (_, __) {
                  return Transform(
                    transform:
                        _buildPerspective()
                          ..rotateX(_rotX)
                          ..rotateY(_rotY)
                          ..translate(0.0, 0.0, 60.0),
                    alignment: Alignment.center,
                    child: ScaleTransition(
                      scale: _scaleAnim,
                      child: PhysicalModel(
                        color: Colors.transparent,
                        shadowColor: Colors.black54,
                        elevation: 24,
                        borderRadius: BorderRadius.circular(20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: SizedBox(
                            width: frameSize * 1.4,
                            height: frameSize * 1.4,
                            child: ModelViewer(
                              src: 'assets/models/mari.glb',
                              backgroundColor: Colors.transparent,
                              autoPlay: true,
                              cameraControls: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
