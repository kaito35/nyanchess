import 'package:flutter/material.dart';
import '../models/piece.dart';

class CellWidget extends StatelessWidget {
  final Piece? piece;
  final bool isSelected;
  final bool isHighlight;
  final bool isDark;

  const CellWidget({
    super.key,
    this.piece,
    this.isSelected = false,
    this.isHighlight = false,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    // Determine background color based on isDark and isSelected properties
    Color backgroundColor;
    if (isSelected) {
      backgroundColor = Colors.yellow.shade300;
    } else if (isDark) {
      backgroundColor = Colors.brown.shade500;
    } else {
      backgroundColor = Colors.brown.shade200;
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSelected
            ? [
          BoxShadow(
            color: Colors.yellow.withOpacity(0.5),
            spreadRadius: 3,
            blurRadius: 5,
          )
        ]
            : null,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Highlight circle for valid moves
          if (isHighlight)
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              width: 70, // サイズを大きく
              height: 70, // サイズを大きく
            ),
          // Piece container
          if (piece != null)
            Container(
              // 四角い駒のサイズを指定
              width: 90, // サイズを大きく
              height: 90, // サイズを大きく
              decoration: BoxDecoration(
                color: Colors.white, // 駒の背景色
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _pieceToEmoji(piece!),
                  style: const TextStyle(fontSize: 60), // フォントサイズを大きく
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Returns a cat-themed emoji for each piece type.
  String _pieceToEmoji(Piece piece) {
    switch (piece.type) {
      case PieceType.king:
        return piece.isFirstPlayer ? "👑🐱" : "🐱👑";
      case PieceType.rook:
        return "🗼🐱";
      case PieceType.bishop:
        return "🔮🐱";
      case PieceType.pawn:
        return "🐾🐱";
    }
  }
}
