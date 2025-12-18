import 'dart:async';
import 'package:flutter/material.dart';

class ScreenAController {
  Timer? _timer;

  void showCongratulations(BuildContext context) {
    _timer?.cancel();

    _timer = Timer(const Duration(seconds: 2), () {
      if (!context.mounted) return;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text('Congratulations 🎉', textAlign: TextAlign.center),

          actions: [
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ),
          ],
        ),
      );
    });
  }

  void dispose() {
    _timer?.cancel();
  }
}
