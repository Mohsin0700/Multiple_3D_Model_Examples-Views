import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class FullscreenPopOut3D extends StatelessWidget {
  const FullscreenPopOut3D({super.key});

  Matrix4 _buildPerspective() {
    final m = Matrix4.identity();
    m.setEntry(3, 2, 0.002); // you can tweak this for more/less depth
    return m;
  }

  @override
  Widget build(BuildContext context) {
    // grab full device size
    final size = MediaQuery.of(context).size;
    final screenW = size.width;
    final screenH = size.height;

    // how big the “frame” is relative to screen
    final frameSize = screenW * 0.8;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Transform(
        transform:
            _buildPerspective()
              ..rotateX(-0.15)
              ..rotateY(0.1),
        alignment: Alignment.center,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 1) full‑screen “screen” background
            Container(
              width: screenW,
              height: screenH,
              color: Colors.grey.shade900,
            ),

            // 2) pop‑out frame (centered)
            Positioned(
              top: (screenH - frameSize) / 2,
              left: (screenW - frameSize) / 2,
              child: Container(
                width: frameSize,
                height: frameSize,
                decoration: BoxDecoration(
                  color: Colors.grey.shade800,
                  border: Border.all(color: Colors.white, width: 4),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            // 3) the model, bigger and popping out
            Positioned(
              // negative offset to push it outside the “frame”
              top: (screenH - frameSize) / 2 - frameSize * 0.3,
              left: (screenW - frameSize) / 2 - frameSize * 0.1,
              child: SizedBox(
                width: frameSize * 1.4, // 40% larger
                height: frameSize * 1.4, // keep square
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ModelViewer(
                    src: 'assets/models/mari.glb',
                    backgroundColor: Colors.transparent,
                    autoPlay: true,
                    cameraControls: true,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
