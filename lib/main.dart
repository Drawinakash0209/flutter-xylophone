import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(XylophoneApp());
}

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key});

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  // 1. Initialize the player
  final player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    // Optional: You can configure the player here if needed (e.g., low latency)
  }

  // 2. THIS IS THE MISSING PART (Disposal)
  @override
  void dispose() {
    // Release the audio player resources when this widget is closed
    player.dispose();
    super.dispose();
  }

  void playSound(int soundNumber) {
    // Note: For a smoother xylophone experience (polyphony),
    // you might want to create a new player instance per tap in complex apps,
    // but for this simple version, using one player is fine.
    player.play(AssetSource('note$soundNumber.wav'));
  }

  Expanded buildKey(Color containerColor, int soundNumber) {
    return Expanded(
      child: InkWell(
        onTap: () {
          playSound(soundNumber);
        },
        child: Container(color: containerColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black, // Makes the colors pop more
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildKey(Colors.red, 1),
              buildKey(Colors.orange, 2),
              buildKey(Colors.yellow, 3),
              buildKey(Colors.green, 4),
              buildKey(Colors.teal, 5),
              buildKey(Colors.blue, 6),
              buildKey(Colors.purple, 7),
            ],
          ),
        ),
      ),
    );
  }
}
