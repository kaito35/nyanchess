import 'package:flutter/material.dart';
import '../widgets/cell_widget.dart';
import '../models/piece.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  final int rows = 4;
  final int columns = 3;

  late List<List<Piece?>> board;

  int? selectedRow;
  int? selectedCol;

  Piece? selectedCapturedPiece;

  bool isFirstPlayerTurn = true;
  bool gameOver = false;
  String? winnerMessage;

  List<Piece> capturedPiecesFirstPlayer = [];
  List<Piece> capturedPiecesSecondPlayer = [];

  @override
  void initState() {
    super.initState();
    _initBoard();
  }

  void _initBoard() {
    board = [
      [Piece(type: PieceType.rook, isFirstPlayer: false), Piece(type: PieceType.king, isFirstPlayer: false), Piece(type: PieceType.bishop, isFirstPlayer: false)],
      [null, Piece(type: PieceType.pawn, isFirstPlayer: false), null],
      [null, Piece(type: PieceType.pawn, isFirstPlayer: true), null],
      [Piece(type: PieceType.bishop, isFirstPlayer: true), Piece(type: PieceType.king, isFirstPlayer: true), Piece(type: PieceType.rook, isFirstPlayer: true)],
    ];
  }

  void onCellTap(int row, int col) {
    if (gameOver) return;

    setState(() {
      // 持ち駒を置く場合
      if (selectedCapturedPiece != null) {
        if (board[row][col] == null) {
          board[row][col] = Piece(
            type: selectedCapturedPiece!.type,
            isFirstPlayer: isFirstPlayerTurn,
          );

          if (isFirstPlayerTurn) {
            capturedPiecesFirstPlayer.remove(selectedCapturedPiece);
          } else {
            capturedPiecesSecondPlayer.remove(selectedCapturedPiece);
          }

          selectedCapturedPiece = null;
          isFirstPlayerTurn = !isFirstPlayerTurn;
        }
        return;
      }

      // 通常の駒の選択・移動
      if (selectedRow == null) {
        if (board[row][col] != null &&
            board[row][col]!.isFirstPlayer == isFirstPlayerTurn) {
          selectedRow = row;
          selectedCol = col;
        }
      } else {
        if (_isValidMove(selectedRow!, selectedCol!, row, col)) {
          final movingPiece = board[selectedRow!][selectedCol!];
          final targetPiece = board[row][col];

          if (targetPiece != null &&
              targetPiece.isFirstPlayer == isFirstPlayerTurn) {
            // 自分の駒は取れない
          } else {
            // 王を取ったら勝利
            if (targetPiece != null && targetPiece.type == PieceType.king) {
              gameOver = true;
              winnerMessage =
              isFirstPlayerTurn ? "先手の勝ち！" : "後手の勝ち！";
            }

            // 持ち駒に追加
            if (targetPiece != null && targetPiece.type != PieceType.king) {
              final captured = Piece(
                type: targetPiece.type,
                isFirstPlayer: isFirstPlayerTurn,
              );
              if (isFirstPlayerTurn) {
                capturedPiecesFirstPlayer.add(captured);
              } else {
                capturedPiecesSecondPlayer.add(captured);
              }
            }

            board[row][col] = movingPiece;
            board[selectedRow!][selectedCol!] = null;

            if (!gameOver) {
              isFirstPlayerTurn = !isFirstPlayerTurn;
            }
          }
        }

        selectedRow = null;
        selectedCol = null;
      }
    });
  }

  bool _isValidMove(int fromRow, int fromCol, int toRow, int toCol) {
    final piece = board[fromRow][fromCol];
    if (piece == null) return false;

    final dRow = toRow - fromRow;
    final dCol = toCol - fromCol;

    switch (piece.type) {
      case PieceType.pawn:
        int forward = piece.isFirstPlayer ? -1 : 1;
        return dRow == forward && dCol == 0;

      case PieceType.king:
        return (dRow.abs() <= 1 && dCol.abs() <= 1);

      case PieceType.rook:
        if (dRow != 0 && dCol != 0) return false;
        return _isPathClear(fromRow, fromCol, toRow, toCol);

      case PieceType.bishop:
        if (dRow.abs() != dCol.abs()) return false;
        return _isPathClear(fromRow, fromCol, toRow, toCol);
    }
  }

  bool _isPathClear(int fromRow, int fromCol, int toRow, int toCol) {
    int stepRow = (toRow - fromRow).sign;
    int stepCol = (toCol - fromCol).sign;

    int currentRow = fromRow + stepRow;
    int currentCol = fromCol + stepCol;

    while (currentRow != toRow || currentCol != toCol) {
      if (board[currentRow][currentCol] != null) return false;
      currentRow += stepRow;
      currentCol += stepCol;
    }
    return true;
  }

  // 移動可能マスハイライト判定
  bool _shouldHighlight(int row, int col) {
    if (selectedRow == null) return false;
    if (board[row][col] != null &&
        board[row][col]!.isFirstPlayer == isFirstPlayerTurn) {
      return false;
    }
    return _isValidMove(selectedRow!, selectedCol!, row, col);
  }

  Widget _buildCapturedPiecesRow(List<Piece> pieces, bool isFirstPlayer) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: pieces.map((p) {
          return GestureDetector(
            onTap: () {
              if (isFirstPlayerTurn == isFirstPlayer && !gameOver) {
                setState(() {
                  selectedCapturedPiece = p;
                  selectedRow = null;
                  selectedCol = null;
                });
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: selectedCapturedPiece == p ? Colors.lightBlue.shade100 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(p.symbol, style: const TextStyle(fontSize: 20)),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ゲームリセット
  void _resetGame() {
    setState(() {
      gameOver = false;
      winnerMessage = null;
      isFirstPlayerTurn = true;
      selectedRow = null;
      selectedCol = null;
      selectedCapturedPiece = null;

      capturedPiecesFirstPlayer.clear();
      capturedPiecesSecondPlayer.clear();

      _initBoard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("にゃんチェス", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.brown.shade800,
        actions: [
          IconButton(
            icon: const Icon(Icons.restart_alt, color: Colors.white),
            onPressed: _resetGame,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                gameOver
                    ? winnerMessage ?? ""
                    : (isFirstPlayerTurn ? "先手の番 🐱" : "後手の番 🐱"),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.brown.shade100,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildCapturedPiecesRow(capturedPiecesSecondPlayer, false),
            const SizedBox(height: 16),
            Center(
              child: AspectRatio(
                aspectRatio: 3 / 4, // 3x4のボードに合わせてアスペクト比を設定
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      childAspectRatio: 1.0,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 0,
                    ),
                    itemCount: rows * columns,
                    itemBuilder: (context, index) {
                      int row = index ~/ columns;
                      int col = index % columns;
                      bool isEven = (row + col) % 2 == 0;
                      return GestureDetector(
                        onTap: () => onCellTap(row, col),
                        child: CellWidget(
                          piece: board[row][col],
                          isSelected: (row == selectedRow && col == selectedCol),
                          isHighlight: _shouldHighlight(row, col),
                          isDark: !isEven,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildCapturedPiecesRow(capturedPiecesFirstPlayer, true),
          ],
        ),
      ),
    );
  }
}
