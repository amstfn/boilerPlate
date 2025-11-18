import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/utils/constants.dart';

part 'splash_page.g.dart';

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  Future<String?> build() async {
    return await _checkAuthStatus();
  }

  Future<String?> _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final secureStorage = ref.read(secureStorageProvider);
    final token = await secureStorage.read(key: AppConstants.authTokenKey);

    if (token != null && token.isNotEmpty) {
      return '/main';
    } else {
      return '/login';
    }
  }
}

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(splashNotifierProvider);

    authState.whenData((route) {
      if (route != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.go(route);
        });
      }
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.flutter_dash,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
            const SizedBox(height: 24),
            Text(
              'Loading...',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}
