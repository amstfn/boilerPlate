/// Auth API client interface for Retrofit
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'auth_request.dart';
import 'auth_response.dart';

part 'auth_api_client.g.dart';

@RestApi(baseUrl: '')
abstract class AuthApiClient {
  factory AuthApiClient(Dio dio, {String? baseUrl}) = _AuthApiClient;

  @POST('/api/auth/login')
  Future<TokenResponse> login(@Body() LoginRequest request);

  @POST('/api/auth/signup')
  Future<dynamic> signup(@Body() SignUpRequest request);

  @POST('/api/auth/refresh-token')
  Future<TokenResponse> refreshToken(@Body() RefreshTokenRequest request);
}
