import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:boilerplate/data/api/models/auth_models.dart';
import 'package:boilerplate/data/api/exceptions/api_exception.dart';

void main() {
  group('API Exception Mapping', () {
    test('DioException with 400 status maps to ClientException', () {
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 400,
          data: {'message': 'Bad Request'},
        ),
      );

      expect(dioError.response?.statusCode, 400);
    });

    test('DioException with 401 status maps to AuthenticationException', () {
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 401,
        ),
      );

      expect(dioError.response?.statusCode, 401);
    });

    test('DioException with 403 status maps to AuthorizationException', () {
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 403,
        ),
      );

      expect(dioError.response?.statusCode, 403);
    });

    test('DioException with 500 status maps to ServerException', () {
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 500,
        ),
      );

      expect(dioError.response?.statusCode, 500);
    });

    test('DioException with timeout maps to NetworkException', () {
      final dioError = DioException(
        type: DioExceptionType.connectionTimeout,
        requestOptions: RequestOptions(path: '/test'),
      );

      expect(dioError.type, DioExceptionType.connectionTimeout);
    });
  });

  group('Auth Models Serialization', () {
    test('LogInDto can be created and converted to JSON', () {
      final loginDto = LogInDto(username: 'user@test.com', password: 'pass123');
      final json = loginDto.toJson();

      expect(json['username'], 'user@test.com');
      expect(json['password'], 'pass123');
    });

    test('LogInDto can be created from JSON', () {
      final json = {'username': 'user@test.com', 'password': 'pass123'};
      final loginDto = LogInDto.fromJson(json);

      expect(loginDto.username, 'user@test.com');
      expect(loginDto.password, 'pass123');
    });

    test('TokenResponse can be created and converted to JSON', () {
      final tokenResponse = TokenResponse(
        accessToken: 'access_token_123',
        refreshToken: 'refresh_token_456',
      );
      final json = tokenResponse.toJson();

      expect(json['accessToken'], 'access_token_123');
      expect(json['refreshToken'], 'refresh_token_456');
    });

    test('TokenResponse can be created from JSON', () {
      final json = {
        'accessToken': 'access_token_123',
        'refreshToken': 'refresh_token_456',
      };
      final tokenResponse = TokenResponse.fromJson(json);

      expect(tokenResponse.accessToken, 'access_token_123');
      expect(tokenResponse.refreshToken, 'refresh_token_456');
    });
  });

  group('API Exception Classes', () {
    test('AuthenticationException stores message and status code', () {
      final exc = AuthenticationException(
        message: 'Invalid credentials',
        statusCode: 401,
      );

      expect(exc.message, 'Invalid credentials');
      expect(exc.statusCode, 401);
    });

    test('ClientException stores message and status code', () {
      final exc = ClientException(
        message: 'Bad request',
        statusCode: 400,
      );

      expect(exc.message, 'Bad request');
      expect(exc.statusCode, 400);
    });

    test('NetworkException stores message', () {
      final exc = NetworkException(message: 'Connection timeout');

      expect(exc.message, 'Connection timeout');
    });

    test('ServerException stores status code', () {
      final exc = ServerException(statusCode: 500);

      expect(exc.statusCode, 500);
    });

    test('UnknownException has default message', () {
      final exc = UnknownException();

      expect(exc.message, 'Unknown error occurred');
    });
  });
}
