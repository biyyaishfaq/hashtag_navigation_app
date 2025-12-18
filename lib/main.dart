import 'package:flutter/material.dart';
import 'package:hashtag_navigation_app/Core/App_Router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Navigation Test App',
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
