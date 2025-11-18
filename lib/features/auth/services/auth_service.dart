/// Auth service encapsulates all auth-related API calls
import 'package:dio/dio.dart';
import '../models/auth_request.dart';
import '../models/auth_response.dart';

class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  /// Login with username and password
  Future<TokenResponse> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      '/api/auth/login',
      data: LoginRequest(username: username, password: password).toJson(),
    );
    return TokenResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Register new user
  Future<dynamic> signup({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      '/api/auth/signup',
      data: SignUpRequest(username: username, password: password).toJson(),
    );
    return response.data;
  }

  /// Refresh access token
  Future<TokenResponse> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      '/api/auth/refresh-token',
      data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
    );
    return TokenResponse.fromJson(response.data as Map<String, dynamic>);
  }
}
