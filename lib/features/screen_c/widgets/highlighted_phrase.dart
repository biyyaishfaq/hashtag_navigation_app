import 'package:flutter/material.dart';

class HighlightedText extends StatelessWidget {
  final String text;

  const HighlightedText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final words = text.split(RegExp(r'\s+'));

    return RichText(
      text: TextSpan(
        children: words.map((word) {
          if (word.startsWith('#')) {
            return TextSpan(
              text: '$word ',
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            );
          }
          return TextSpan(
            text: '$word ',
            style: const TextStyle(color: Colors.black),
          );
        }).toList(),
      ),
    );
  }
}
