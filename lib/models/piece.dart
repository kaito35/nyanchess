enum PieceType { king, rook, bishop, pawn }

class Piece {
  final PieceType type;
  final bool isFirstPlayer; // 先手/後手の区別

  Piece({required this.type, required this.isFirstPlayer});
  String get symbol {
    switch (type) {
      case PieceType.pawn:
        return "歩";
      case PieceType.king:
        return "王";
      case PieceType.rook:
        return "飛";
      case PieceType.bishop:
        return "角";
    }
  }

}

