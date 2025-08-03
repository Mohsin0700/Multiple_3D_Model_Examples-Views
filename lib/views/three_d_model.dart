import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ThreeDModel extends StatefulWidget {
  const ThreeDModel({super.key});

  @override
  State<ThreeDModel> createState() => _ThreeDModelState();
}

class _ThreeDModelState extends State<ThreeDModel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("3D Model Testing"),
        backgroundColor: Colors.red[100],
      ),
      body: Center(
        child: SizedBox(
          height: 300,
          width: 300,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(width: 300, height: 300, color: Colors.grey[300]),
              Positioned(
                top: -20, // upar 20px bahar
                left: -20, // left se bhi
                right: -20,
                bottom: -20,
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Transform.scale(
                    scale: 1.2,
                    child: ModelViewer(
                      src: 'assets/models/mari.glb',
                      animationName: 'all',
                      autoPlay: true,
                      arModes: const [
                        'scene-viewer', // Android ARCore
                        'quick-look',
                      ],
                      loading: Loading.eager,
                      cameraControls: true,
                      interactionPrompt: InteractionPrompt.auto,
                      interactionPromptStyle: InteractionPromptStyle.basic,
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
