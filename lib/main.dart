import 'package:flutter/material.dart';
import 'screens/board_screen.dart';

void main() {
  runApp(const MyApp()); // ← const を追加
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // ← key パラメータ追加

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BoardScreen(), // ← BoardScreen も const にできるようにする
    );
  }
}
