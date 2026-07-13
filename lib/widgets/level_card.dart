import 'package:flutter/material.dart';

class LevelCard extends StatelessWidget {
  final int level;
  final int maxNumber;
  final int lives;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.level,
    required this.maxNumber,
    required this.lives,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _getGradientColors(level),
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level $level',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Number: 0 – $maxNumber',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.white, size: 24),
                  const SizedBox(width: 5),
                  Text(
                    '$lives',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getGradientColors(int level) {
    switch (level) {
      case 1:
        return [Colors.green.shade400, Colors.teal.shade300];
      case 2:
        return [Colors.orange.shade400, Colors.deepOrange.shade300];
      case 3:
        return [Colors.red.shade400, Colors.pink.shade300];
      default:
        return [Colors.blue, Colors.lightBlue];
    }
  }
}
