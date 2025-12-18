import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hashtag_navigation_app/Controllers/Screen%20a_controller.dart';
import 'package:hashtag_navigation_app/features/screen_a/widgets/navigate_button.dart';

class ScreenAPage extends StatefulWidget {
  const ScreenAPage({super.key});

  @override
  State<ScreenAPage> createState() => _ScreenAPageState();
}

class _ScreenAPageState extends State<ScreenAPage> {
  final ScreenAController _controller = ScreenAController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Screen A', style: TextStyle(color: Colors.black)),
      ),
      body: Center(
        child: NavigateButton(
          title: 'Go to Screen B',
          onPressed: () async {
            // Wt screen B
            await context.push('/screenB');

            //show popup after 2 seconds
            _controller.showCongratulations(context);
          },
        ),
      ),
    );
  }
}
