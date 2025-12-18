import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hashtag_navigation_app/Controllers/screen_c_controller.dart';
import 'widgets/cardwidget.dart';
import 'widgets/highlighted_phrase.dart';

class ScreenCPage extends StatefulWidget {
  final String initialPhrase;
  final List<String> initialHashtags;

  const ScreenCPage({
    super.key,
    this.initialPhrase = '',
    this.initialHashtags = const [],
  });

  @override
  State<ScreenCPage> createState() => _ScreenCPageState();
}

class _ScreenCPageState extends State<ScreenCPage> {
  late final ScreenCController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScreenCController(
      initialPhrase: widget.initialPhrase,
      initialHashtags: widget.initialHashtags,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    context.pop({
      'phrase': _controller.phraseController.text,
      'hashtags': _controller.getFinalHashtags(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Screen C', style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //phrase card
            CardContainer(
              title: 'Phrase',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _controller.phraseController,
                    maxLines: 3,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Type phrase with #hashtags',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// Live highlighted preview
                  //  HighlightedText(text: _controller.phraseController.text),
                ],
              ),
            ),

            const SizedBox(height: 16),

            //hashtag card
            CardContainer(
              title: 'Hashtags',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _controller.hashtagController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: '#flutter #dart',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// Hilight hashtag preview
                  HighlightedText(text: _controller.hashtagController.text),
                ],
              ),
            ),

            const Spacer(),

            //sumbit button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _submit,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Submit',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
