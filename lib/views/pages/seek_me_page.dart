import 'package:flutter/material.dart';
import 'package:hive/state/map_state.dart';
import 'package:hive/views/widgets/interactive_map_widget.dart';
import 'package:lottie/lottie.dart';

class SeekMePage extends StatelessWidget {
  final MapState mapState;

  const SeekMePage({super.key, required this.mapState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SeekMe'),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 255, 212, 144),
      ),
      body: Stack(
        children: [
          Positioned.fill(child: InteractiveMapWidget(mapState: mapState)),

          Center(
            child: SizedBox(
              width: 100,
              height: 100,
              child: Lottie.asset('assets/lotties/location_loading.json'),
            ),
          ),

          Positioned(
            top: -30,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                16,
                60,
                16,
                20,
              ), // Accounts for status bar
              color: const Color(
                0xFFFFCCAA,
              ), // Matches your design's light peach
              child: const Text(
                'Your Location is successfully shared to your emergency contacts!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              color: const Color(0xFFFFCCAA),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(
                    0xFFD35400,
                  ), // Burnt orange color
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'STOP SHARING',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
