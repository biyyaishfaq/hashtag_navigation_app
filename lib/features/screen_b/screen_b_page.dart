import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hashtag_navigation_app/features/screen_c/widgets/cardwidget.dart';
import 'package:hashtag_navigation_app/features/screen_c/widgets/highlighted_phrase.dart';
import 'widgets/navigate_button.dart';

class ScreenBPage extends StatefulWidget {
  final String phrase;
  final List<String> hashtags;

  const ScreenBPage({super.key, required this.phrase, required this.hashtags});

  @override
  State<ScreenBPage> createState() => _ScreenBPageState();
}

class _ScreenBPageState extends State<ScreenBPage> {
  late String phrase;
  late List<String> hashtags;

  @override
  void initState() {
    super.initState();
    phrase = widget.phrase;
    hashtags = widget.hashtags;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen B'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // phrase card
            SizedBox(
              width: double.infinity,
              height: 120,
              child: CardContainer(
                title: 'Phrase',
                child: HighlightedText(text: phrase),
              ),
            ),
            const SizedBox(height: 16),

            // hashtag card
            SizedBox(
              width: double.infinity,
              height: 150,
              child: CardContainer(
                title: 'Hashtags',
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: hashtags
                        .map((tag) => HighlightedText(text: tag))
                        .toList(),
                  ),
                ),
              ),
            ),

            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                NavigateButton(title: 'Back', onPressed: () => context.pop()),
                NavigateButton(
                  title: 'Next',
                  onPressed: () async {
                    final result =
                        await context.push(
                              '/screenC',
                              extra: {'phrase': phrase, 'hashtags': hashtags},
                            )
                            as Map<String, dynamic>?;

                    if (result != null) {
                      setState(() {
                        phrase = result['phrase'] as String;
                        hashtags = List<String>.from(
                          result['hashtags'] as List,
                        );
                      });
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
