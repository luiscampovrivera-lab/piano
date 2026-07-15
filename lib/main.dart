import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Piano(),
      ),
    );
  }
}

class Piano extends StatefulWidget {
  const Piano({super.key});

  @override
  State<Piano> createState() => _PianoState();
}

class _PianoState extends State<Piano> {
  final player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Rojo
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.red,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note1.wav')),
            child: const SizedBox.shrink(), // Oculta el texto por completo
          ),
        ),
        
        // 2. Naranja
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note2.wav')),
            child: const SizedBox.shrink(),
          ),
        ),
        
        // 3. Amarillo
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.amber,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note3.wav')),
            child: const SizedBox.shrink(),
          ),
        ),
        
        // 4. Verde
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.green,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note4.wav')),
            child: const SizedBox.shrink(),
          ),
        ),

        // 5. Verde Oscuro (Nota 6)
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.green[800],
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note6.wav')),
            child: const SizedBox.shrink(),
          ),
        ),
        
        // 6. Azul
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note5.wav')),
            child: const SizedBox.shrink(),
          ),
        ),

        // 7. Morado (Nota 7)
        Expanded(
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: const RoundedRectangleBorder(),
            ),
            onPressed: () async => await player.play(AssetSource('note7.wav')),
            child: const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}
