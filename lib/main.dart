// ignore_for_file: unused_element, unused_field

import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

const Color primaryColor = Color(0xFF880E4F);
const Color accentColor = Color(0xFFF06292);
const Color playerXColor = Color(0xFF4A148C);
const Color playerOColor = Color(0xFFF8BBD0);

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Girlish Tic Tac Toe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
        ).copyWith(primary: primaryColor, secondary: accentColor),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        fontFamily: 'Georgia',
      ),
      home: const TicTacToeGame(),
    );
  }
}

class TicTacToeGame extends StatefulWidget {
  const TicTacToeGame({super.key});

  @override
  State<TicTacToeGame> createState() => _TicTacToeGameState();
}

class _TicTacToeGameState extends State<TicTacToeGame> {
  List<String> _board = List.filled(9, '');
  bool _isXTurn = true;
  String? _winner;
  int _moveCount = 0;

  int _scoreX = 0;
  int _scoreO = 0;

  Widget _buildBox(int index) {
    return GestureDetector(
      onTap: () => _handleTap(index),
      child: Container(
        decoration: BoxDecoration(
          color: _board[index].isEmpty
              ? Colors.white
              : playerOColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: accentColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            _board[index],
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w900,
              color: _board[index] == 'X' ? playerXColor : primaryColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScoreCard(String label, int score, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 18,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          '$score',
          style: TextStyle(
            fontSize: 36,
            color: color,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Color currentPlayerColor = _isXTurn ? playerXColor : primaryColor;
    String currentPlayerSymbol = _isXTurn ? 'X' : 'O';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Elegant Tic Tac Toe',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 10,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: accentColor, width: 1),
                    ),
                    child: Text(
                      _winner != null
                          ? 'Game Over!'
                          : 'Current Turn: $currentPlayerSymbol',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _winner != null
                            ? primaryColor
                            : currentPlayerColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildScoreCard(
                        'Player X (Purple)',
                        _scoreX,
                        playerXColor,
                      ),
                      _buildScoreCard('Player O (Pink)', _scoreO, primaryColor),
                    ],
                  ),
                ],
              ),
            ),

            Center(
              child: SizedBox(
                width: 300.0,
                height: 300.0,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 9,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.0,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                        ),
                    itemBuilder: (context, index) {
                      return _buildBox(index);
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: ElevatedButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  'New Game',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor.withOpacity(0.8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- SEGMENT 2: WIN, LOOSE, DRAW LOGIC ---

  void _handleTap(int index) {}

  void _checkWinner() {}

  void _showResultDialog(String message) {}

  void _resetGame() {}
}
