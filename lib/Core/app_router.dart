import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hashtag_navigation_app/features/screen_a/screen_a_page.dart';
import 'package:hashtag_navigation_app/features/screen_b/screen_b_page.dart';
import 'package:hashtag_navigation_app/features/screen_c/screen_c_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const ScreenAPage()),
      GoRoute(
        path: '/screenB',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;

          return ScreenBPage(
            phrase: data?['phrase'] ?? '',
            hashtags: List<String>.from(data?['hashtags'] ?? []),
          );
        },
      ),
      GoRoute(
        path: '/screenC',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          return ScreenCPage(
            initialPhrase: data?['phrase'] ?? '',
            initialHashtags: List<String>.from(data?['hashtags'] ?? []),
          );
        },
      ),
    ],
  );
}
