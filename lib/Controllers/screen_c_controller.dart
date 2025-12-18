import 'package:flutter/material.dart';

class ScreenCController {
  final TextEditingController phraseController;
  final TextEditingController hashtagController;

  ScreenCController({
    String initialPhrase = '',
    List<String> initialHashtags = const [],
  }) : phraseController = TextEditingController(text: initialPhrase),
       hashtagController = TextEditingController(
         text: initialHashtags.join(', '),
       );

  /// extract hashtags safely
  Set<String> extractHashtags(String text) {
    final regex = RegExp(r'\B#\w+');
    return regex.allMatches(text).map((m) => m.group(0)!).toSet();
  }

  /// final hashtags (call only on submit button)
  List<String> getFinalHashtags() {
    final fromPhrase = extractHashtags(phraseController.text);
    final manual = extractHashtags(hashtagController.text);

    return {...fromPhrase, ...manual}.toList();
  }

  void dispose() {
    phraseController.dispose();
    hashtagController.dispose();
  }
}
