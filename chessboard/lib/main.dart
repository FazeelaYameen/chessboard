import 'package:flutter/material.dart';

void main() {
  runApp(const ChessBoardApp());
}

class ChessBoardApp extends StatelessWidget {
  const ChessBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Container(
            width: 320,  // board size
            height: 320,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8, // 8 columns
              ),
              itemCount: 64, // 8 × 8
              itemBuilder: (context, index) {
                final int row = index ~/ 8;
                final int col = index % 8;

                // black OR white
                final bool isBlack = (row + col) % 2 == 1;

                return Container(
                  color: isBlack ? Colors.black : Colors.white,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}