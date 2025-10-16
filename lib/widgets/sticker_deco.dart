import 'package:flutter/material.dart';

class StickerDecoration extends StatelessWidget {
  const StickerDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned(
          top: 60,
          left: 30,
          child: Icon(Icons.star_rounded, color: Colors.amber, size: 30),
        ),
        Positioned(
          top: 120,
          right: 40,
          child: Icon(Icons.favorite, color: Colors.pinkAccent, size: 28),
        ),
        Positioned(
          bottom: 100,
          left: 50,
          child: Icon(Icons.star_rounded, color: Colors.purpleAccent, size: 25),
        ),
        Positioned(
          bottom: 60,
          right: 30,
          child: Icon(Icons.favorite, color: Colors.orange, size: 26),
        ),
      ],
    );
  }
}
