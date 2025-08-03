import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ThreedModel extends StatefulWidget {
  const ThreedModel({super.key});

  @override
  State<ThreedModel> createState() => _ThreedModelState();
}

class _ThreedModelState extends State<ThreedModel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("3D Model Testing"),
      //   backgroundColor: Colors.red[100],
      // ),
      body: Center(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Transform.scale(
            scale: 1.5,
            child: ModelViewer(
              backgroundColor: Colors.grey,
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
    );
  }
}
