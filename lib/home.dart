import 'package:flutter/material.dart';
// import 'package:maki/views/maki1.dart';
import 'package:maki/views/maki3.dart';
import 'package:maki/views/maki6.dart';
import 'package:maki/views/maki7.dart';
import 'package:maki/views/maki8.dart';
import 'package:maki/views/maki9.dart';
import 'package:maki/views/maki10.dart';
import 'package:maki/views/three_d_model.dart';
import 'package:maki/views/threed_card.dart';
import 'package:maki/views/threed_model.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Homepage"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red.shade200, Colors.red.shade400],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Below are the maki examples",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 193, 5, 105),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    textAlign: TextAlign.left,
                    "Note:",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 193, 5, 105),
                    ),
                  ),
                ],
              ),

              Text(
                "1- Press any button to see the maki examples",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 193, 5, 105),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "2-Device's back button can also be used to go back",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 193, 5, 105),
                ),
              ),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (context) => Maki1()),
              //     );
              //   },
              //   child: Text("Maki 1st"),
              // ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ThreeDModel()),
                  );
                },
                child: Text("Maki 2nd"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ThreedModel()),
                  );
                },
                child: Text("Maki 3rd"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ThreedCard()),
                  );
                },
                child: Text("Maki 4th"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FullscreenPopOut3D(),
                    ),
                  );
                },
                child: Text("Maki 5th"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Maki6()),
                  );
                },
                child: Text("Maki 6th"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Maki7()),
                  );
                },
                child: Text("Maki 7th"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Maki8()),
                  );
                },
                child: Text("Maki 8th"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Maki9()),
                  );
                },
                child: Text("Maki 9th"),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Maki10()),
                  );
                },
                child: Text("Maki 10th"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
