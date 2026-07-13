import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isEnabled;

  const SubmitButton({
    super.key,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: isEnabled
            ? const LinearGradient(
                colors: [Colors.deepPurpleAccent, Colors.blueAccent],
              )
            : const LinearGradient(
                colors: [Colors.grey, Colors.blueGrey],
              ),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: Colors.deepPurpleAccent.withAlpha(128),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                )
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: isEnabled ? onPressed : null,
          child: const Center(
            child: Text(
              'Submit Guess',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
