import 'dart:math';

class RandomService {
  final Random _random = Random();

  /// Generates a random number between 0 and [maxLimit]
  int generateRandomNumber(int maxLimit) {
    return _random.nextInt(maxLimit + 1); // +1 because nextInt is exclusive
  }
}
