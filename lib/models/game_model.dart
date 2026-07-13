import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';
import '../services/random_service.dart';

enum GuessStatus { none, tooHigh, tooLow, correct }

class GameModel extends ChangeNotifier {
  final RandomService _randomService = RandomService();
  // final AudioPlayer _audioPlayer = AudioPlayer();

  int _level = 1;
  int _maxLives = 5;
  int _lives = 5;
  int _targetNumber = 0;
  int _attempts = 0;
  int _maxNumber = 100;
  int _score = 0;
  
  GuessStatus _lastGuessStatus = GuessStatus.none;
  int? _lastGuessedNumber;

  // Getters
  int get level => _level;
  int get lives => _lives;
  int get maxLives => _maxLives;
  int get attempts => _attempts;
  int get maxNumber => _maxNumber;
  int get score => _score;
  GuessStatus get lastGuessStatus => _lastGuessStatus;
  int? get lastGuessedNumber => _lastGuessedNumber;
  int get targetNumber => _targetNumber;

  bool get isGameOver => _lives <= 0 && _lastGuessStatus != GuessStatus.correct;
  bool get isWinner => _lastGuessStatus == GuessStatus.correct;

  void startGame(int selectedLevel, {bool resetScore = true}) {
    _level = selectedLevel;
    if (resetScore) {
      _score = 0;
    }
    
    // Set parameters based on level
    if (_level == 1) {
      _maxNumber = 10;
      _maxLives = 3;
    } else if (_level == 2) {
      _maxNumber = 50;
      _maxLives = 5;
    } else {
      _maxNumber = 100;
      _maxLives = 5;
    }

    _lives = _maxLives;
    _attempts = 0;
    _lastGuessStatus = GuessStatus.none;
    _lastGuessedNumber = null;
    
    // Generate new random number
    _targetNumber = _randomService.generateRandomNumber(_maxNumber);
    
    notifyListeners();
  }

  void makeGuess(int guess) {
    if (isGameOver || isWinner) return;

    _attempts++;
    _lastGuessedNumber = guess;

    if (guess == _targetNumber) {
      _lastGuessStatus = GuessStatus.correct;
      // Calculate score based on level and remaining lives
      int basePoints = _level * 100;
      int bonusPoints = _lives * 20 * _level;
      _score += (basePoints + bonusPoints);
      
      _playSound('correct.mp3');
    } else if (guess > _targetNumber) {
      _lastGuessStatus = GuessStatus.tooHigh;
      _lives--;
      _playSound('wrong.mp3');
    } else {
      _lastGuessStatus = GuessStatus.tooLow;
      _lives--;
      _playSound('wrong.mp3');
    }

    if (isGameOver) {
      _playSound('game_over.mp3');
    }

    notifyListeners();
  }

  void playNextLevel() {
    if (_level < 3) {
      startGame(_level + 1, resetScore: false);
    } else {
      startGame(1, resetScore: true); // Reset to level 1 if beat level 3
    }
  }

  void _playSound(String fileName) async {
    // Note: The sound files need to be in assets/sounds/ for this to work.
    // Ensure you add correct.mp3, wrong.mp3, and game_over.mp3 to assets/sounds/
    try {
      // await _audioPlayer.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      debugPrint("Error playing sound: $e");
    }
  }
}
