import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';
import '../widgets/level_card.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.purple.shade900, Colors.deepPurple.shade500],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 50),
              // Title
              const Text(
                'Guess My Number',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(color: Colors.black45, blurRadius: 10, offset: Offset(2, 2)),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Select Difficulty',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 30),
              
              // Level Selection
              Expanded(
                child: ListView(
                  children: [
                    LevelCard(
                      level: 1,
                      maxNumber: 10,
                      lives: 3,
                      onTap: () => _startGame(context, 1),
                    ),
                    LevelCard(
                      level: 2,
                      maxNumber: 50,
                      lives: 5,
                      onTap: () => _startGame(context, 2),
                    ),
                    LevelCard(
                      level: 3,
                      maxNumber: 100,
                      lives: 5,
                      onTap: () => _startGame(context, 3),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startGame(BuildContext context, int level) {
    // Start game in model and navigate
    context.read<GameModel>().startGame(level, resetScore: true);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GameScreen()),
    );
  }
}
