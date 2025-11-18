import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../pages/splash/splash_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/register_page.dart';
import '../pages/main/main_page.dart';
import '../pages/cards/card_detail_page.dart';
import '../pages/cards/create_card_page.dart';
import '../pages/profile/edit_profile_page.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/main',
        name: 'main',
        builder: (context, state) => const MainPage(),
        routes: [
          GoRoute(
            path: 'card/:id',
            name: 'card-detail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return CardDetailPage(cardId: id);
            },
          ),
          GoRoute(
            path: 'create-card',
            name: 'create-card',
            builder: (context, state) => const CreateCardPage(),
          ),
          GoRoute(
            path: 'edit-profile',
            name: 'edit-profile',
            builder: (context, state) => const EditProfilePage(),
          ),
        ],
      ),
    ],
  );
}
