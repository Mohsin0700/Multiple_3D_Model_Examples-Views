import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ThreedCard extends StatefulWidget {
  const ThreedCard({super.key});

  @override
  State<ThreedCard> createState() => _ThreedCardState();
}

class _ThreedCardState extends State<ThreedCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("3D Model Testing"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red.shade200, Colors.red.shade400],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "3D Model Preview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 300,
                  child: ModelViewer(
                    backgroundColor: Colors.grey[200]!,
                    src: 'assets/models/mari.glb',
                    autoPlay: true,
                    cameraControls: true,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Swipe to rotate, pinch to zoom",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       ElevatedButton.icon(
      //         onPressed: () {
      //           // AR mode trigger logic
      //         },
      //         icon: Icon(Icons.view_in_ar),
      //         label: Text("AR Mode"),
      //       ),
      //       OutlinedButton.icon(
      //         onPressed: () {
      //           // Reset camera logic
      //         },
      //         icon: Icon(Icons.refresh),
      //         label: Text("Reset"),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
