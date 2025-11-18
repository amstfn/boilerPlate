/// Auth repository handles business logic and error mapping
import 'package:dio/dio.dart';
import 'package:boilerplate/core/exceptions/api_exceptions.dart';
import '../models/auth_response.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _service;

  AuthRepository(this._service);

  /// Login user
  Future<TokenResponse> login({
    required String username,
    required String password,
  }) async {
    try {
      return await _service.login(username: username, password: password);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Register new user
  Future<dynamic> signup({
    required String username,
    required String password,
  }) async {
    try {
      return await _service.signup(username: username, password: password);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Refresh token
  Future<TokenResponse> refreshToken(String refreshToken) async {
    try {
      return await _service.refreshToken(refreshToken);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Map DioException to ApiException
  ApiException _mapException(DioException e) {
    final statusCode = e.response?.statusCode;

    switch (statusCode) {
      case 400:
      case 422:
        return ClientException(
          message: e.response?.data?['message'] ?? 'Invalid input',
          statusCode: statusCode,
          originalError: e,
        );
      case 401:
        return AuthenticationException(
          message: 'Invalid credentials',
          statusCode: statusCode,
          originalError: e,
        );
      case 403:
        return AuthorizationException(
          statusCode: statusCode,
          originalError: e,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(
          statusCode: statusCode,
          originalError: e,
        );
      default:
        if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout) {
          return NetworkException(
            message: 'Connection timeout',
            originalError: e,
          );
        }
        return UnknownException(
          message: e.message ?? 'Unknown error',
          originalError: e,
        );
    }
  }
}
