import 'package:flutter/material.dart';

class XOXGameUI extends StatefulWidget {
  const XOXGameUI({super.key});

  @override
  State<XOXGameUI> createState() => _XOXGameUIState();
}

class _XOXGameUIState extends State<XOXGameUI> {
  List<String> board = List.filled(9, '');
  bool xTurn = true;
  String winner = '';
  bool gameOver = false;
  int xScore = 0;
  int oScore = 0;
  int draws = 0;

  void _onTilePressed(int index) {
    if (board[index] == '' && !gameOver) {
      setState(() {
        board[index] = xTurn ? 'X' : 'O';
        xTurn = !xTurn;
        _checkWinner();
      });
    }
  }

  void _checkWinner() {
    // Check rows
    for (int i = 0; i < 9; i += 3) {
      if (board[i] != '' && board[i] == board[i + 1] && board[i] == board[i + 2]) {
        _endGame(board[i]);
        return;
      }
    }

    // Check columns
    for (int i = 0; i < 3; i++) {
      if (board[i] != '' && board[i] == board[i + 3] && board[i] == board[i + 6]) {
        _endGame(board[i]);
        return;
      }
    }

    // Check diagonals
    if (board[0] != '' && board[0] == board[4] && board[0] == board[8]) {
      _endGame(board[0]);
      return;
    }
    if (board[2] != '' && board[2] == board[4] && board[2] == board[6]) {
      _endGame(board[2]);
      return;
    }

    // Check for draw
    if (!board.contains('')) {
      _endGame('Draw');
    }
  }

  void _endGame(String result) {
    setState(() {
      gameOver = true;
      winner = result;
      if (result == 'X') {
        xScore++;
      } else if (result == 'O') {
        oScore++;
      } else {
        draws++;
      }
    });
  }

  void _resetGame() {
    setState(() {
      board = List.filled(9, '');
      xTurn = true;
      winner = '';
      gameOver = false;
    });
  }

  void _resetScores() {
    setState(() {
      xScore = 0;
      oScore = 0;
      draws = 0;
      _resetGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              Color(0xFF5EE6EC),
              Color(0xFF0857C2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'XOX Game',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              
              // Game Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        
                        // Game Title
                        const Text(
                          'Tic-Tac-Toe',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Player X vs Player O',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 32),
                        
                        // Score Board
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildScoreCard('Player X', xScore, const Color(0xFF5EE6EC)),
                              _buildScoreCard('Player O', oScore, const Color(0xFF0857C2)),
                              _buildScoreCard('Draws', draws, Colors.grey),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Current Player Indicator
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: (xTurn ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2)).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: xTurn ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person,
                                color: xTurn ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Current Turn: Player ${xTurn ? 'X' : 'O'}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: xTurn ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Game Board
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _buildTile(0),
                                    _buildTile(1),
                                    _buildTile(2),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _buildTile(3),
                                    _buildTile(4),
                                    _buildTile(5),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _buildTile(6),
                                    _buildTile(7),
                                    _buildTile(8),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Game Result
                        if (gameOver) ...[
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: winner == 'Draw' 
                                  ? Colors.orange[50] 
                                  : (winner == 'X' ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2)).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: winner == 'Draw' 
                                    ? Colors.orange[200]! 
                                    : (winner == 'X' ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2)),
                              ),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  winner == 'Draw' ? Icons.handshake : Icons.emoji_events,
                                  size: 48,
                                  color: winner == 'Draw' 
                                      ? Colors.orange 
                                      : (winner == 'X' ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2)),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  winner == 'Draw' ? 'It\'s a Draw!' : 'Player $winner Wins!',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: winner == 'Draw' 
                                        ? Colors.orange[700] 
                                        : (winner == 'X' ? const Color(0xFF5EE6EC) : const Color(0xFF0857C2)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                        
                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _resetGame,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0857C2),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'New Game',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _resetScores,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF0857C2),
                                  side: const BorderSide(color: Color(0xFF0857C2)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Reset Scores',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreCard(String player, int score, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            player == 'Player X' ? Icons.close : (player == 'Player O' ? Icons.circle_outlined : Icons.handshake),
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          player,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          score.toString(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildTile(int index) {
    return GestureDetector(
      onTap: () => _onTilePressed(index),
      child: Container(
        width: 80,
        height: 80,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Center(
          child: board[index] == 'X'
              ? const Icon(
                  Icons.close,
                  size: 40,
                  color: Color(0xFF5EE6EC),
                )
              : board[index] == 'O'
                  ? const Icon(
                      Icons.circle_outlined,
                      size: 40,
                      color: Color(0xFF0857C2),
                    )
                  : null,
        ),
      ),
    );
  }
} 