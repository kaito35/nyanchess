enum PieceType { king, rook, bishop, pawn }

class Piece {
  final PieceType type;
  final bool isFirstPlayer; // 先手/後手の区別

  Piece({required this.type, required this.isFirstPlayer});

  String get symbol {
    switch (type) {
      case PieceType.pawn:
        return "🐾";
      case PieceType.king:
        return "👑";
      case PieceType.rook:
        return "🗼";
      case PieceType.bishop:
        return "🔮";
    }
  }
}
