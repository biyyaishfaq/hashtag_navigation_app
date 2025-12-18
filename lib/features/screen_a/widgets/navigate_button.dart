import 'package:flutter/material.dart';

class NavigateButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const NavigateButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: Text(title),
    );
  }
}
