import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';
import '../widgets/life_indicator.dart';
import '../widgets/guess_box.dart';
import '../widgets/submit_button.dart';
import '../widgets/result_text.dart';
import 'game_over_screen.dart';
import 'winner_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final TextEditingController _guessController = TextEditingController();

  @override
  void dispose() {
    _guessController.dispose();
    super.dispose();
  }

  void _submitGuess() {
    if (_guessController.text.isEmpty) return;
    
    final guess = int.tryParse(_guessController.text);
    if (guess == null) return;

    final gameModel = context.read<GameModel>();
    gameModel.makeGuess(guess);
    _guessController.clear();

    // Check game state for navigation
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      if (gameModel.isWinner) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const WinnerScreen()),
        );
      } else if (gameModel.isGameOver) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const GameOverScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo.shade900, Colors.blue.shade600],
          ),
        ),
        child: SafeArea(
          child: Consumer<GameModel>(
            builder: (context, game, child) {
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // Top Info Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Level ${game.level}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Score: ${game.score}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.amberAccent,
                              ),
                            ),
                            Text(
                              'Attempts: ${game.attempts}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Lives Indicator
                    LifeIndicator(
                      maxLives: game.maxLives,
                      currentLives: game.lives,
                    ),
                    
                    const Spacer(),
                    
                    // Instruction Text
                    Text(
                      'Guess a number between\n0 and ${game.maxNumber}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30),
                    
                    // Input Box
                    GuessBox(
                      controller: _guessController,
                      enabled: !game.isGameOver && !game.isWinner,
                    ),
                    const SizedBox(height: 20),
                    
                    // Feedback Result
                    ResultText(status: game.lastGuessStatus),
                    const SizedBox(height: 10),
                    
                    if (game.lastGuessedNumber != null)
                      Text(
                        'Last guess: ${game.lastGuessedNumber}',
                        style: const TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      
                    const Spacer(),
                    
                    // Submit Button
                    SubmitButton(
                      onPressed: _submitGuess,
                      isEnabled: !game.isGameOver && !game.isWinner,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
