import 'package:flutter/material.dart';
import '../models/piece.dart';

class CellWidget extends StatelessWidget {
  final Piece? piece;
  final bool isSelected;
  final bool isHighlight;

  const CellWidget({super.key, this.piece, this.isSelected = false, this.isHighlight = false,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Colors.yellow[300] : Colors.brown[200],
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: piece == null
            ? null
            : Text(
          _pieceToEmoji(piece!),
          style: const TextStyle(fontSize: 32),
        ),
      ),
    );
  }

  String _pieceToEmoji(Piece piece) {
    switch (piece.type) {
      case PieceType.king:
        return piece.isFirstPlayer ? "👑🐱" : "🐱👑";
      case PieceType.rook:
        return "🪜🐱";
      case PieceType.bishop:
        return "🔮🐱";
      case PieceType.pawn:
        return "🐾🐱";
    }
  }
}
