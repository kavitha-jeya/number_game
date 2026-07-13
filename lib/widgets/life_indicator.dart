import 'package:flutter/material.dart';

class LifeIndicator extends StatelessWidget {
  final int maxLives;
  final int currentLives;

  const LifeIndicator({
    super.key,
    required this.maxLives,
    required this.currentLives,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(maxLives, (index) {
        // Show solid heart if index is less than current lives, else empty heart
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: Icon(
            index < currentLives ? Icons.favorite : Icons.favorite_border,
            key: ValueKey<bool>(index < currentLives),
            color: Colors.redAccent,
            size: 40,
          ),
        );
      }),
    );
  }
}
