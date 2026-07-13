import 'package:flutter/material.dart';
import '../models/game_model.dart';

class ResultText extends StatelessWidget {
  final GuessStatus status;

  const ResultText({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    if (status == GuessStatus.none) {
      return const SizedBox(height: 40); // Placeholder to avoid jumping UI
    }

    String message = '';
    Color color = Colors.black;

    switch (status) {
      case GuessStatus.tooHigh:
        message = '⬇️ Too High';
        color = Colors.orangeAccent;
        break;
      case GuessStatus.tooLow:
        message = '⬆️ Too Low';
        color = Colors.blueAccent;
        break;
      case GuessStatus.correct:
        message = '🎉 Correct!';
        color = Colors.green;
        break;
      default:
        break;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        );
      },
      child: Text(
        message,
        key: ValueKey<GuessStatus>(status),
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: color,
          shadows: [
            Shadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
      ),
    );
  }
}
