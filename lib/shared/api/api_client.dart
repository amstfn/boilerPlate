/// Shared Dio API client configuration
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:boilerplate/config/app_config.dart';
import 'package:boilerplate/core/utils/constants.dart';
import 'package:boilerplate/shared/interceptors/auth_interceptor.dart';

part 'api_client.g.dart';

@riverpod
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // Add logging interceptor
  if (AppConfig.enableLogging) {
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  // Add auth interceptor
  dio.interceptors.add(AuthInterceptor(ref));

  return dio;
}
