/// Auth interceptor handles token injection and 401 responses
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:boilerplate/core/utils/constants.dart';
import 'package:boilerplate/core/storage/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final Ref ref;
  bool _isRefreshing = false;

  AuthInterceptor(this.ref);

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final storage = ref.read(secureStorageProvider);
      final token = await storage.read(key: AppConstants.authTokenKey);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (_) {
      // ignore errors reading token
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 errors by attempting token refresh
    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;

      try {
        final storage = ref.read(secureStorageProvider);
        final refreshToken =
            await storage.read(key: AppConstants.refreshTokenKey);

        if (refreshToken != null && refreshToken.isNotEmpty) {
          // For now, mark the token as invalid
          // In a real app, you'd call the refresh endpoint here
          await storage.delete(key: AppConstants.authTokenKey);
          _isRefreshing = false;
          handler.next(err);
        } else {
          _handleLogout();
          handler.next(err);
        }
      } catch (e) {
        _handleLogout();
        handler.next(err);
      }
    } else {
      handler.next(err);
    }
  }

  void _handleLogout() {
    try {
      final storage = ref.read(secureStorageProvider);
      storage.deleteAll();
    } catch (_) {}
  }
}
