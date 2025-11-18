/// Core API exceptions used across the app
abstract class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic originalError;

  ApiException({
    required this.message,
    this.statusCode,
    this.originalError,
  });

  @override
  String toString() => message;
}

class AuthenticationException extends ApiException {
  AuthenticationException({
    String message = 'Authentication failed',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}

class AuthorizationException extends ApiException {
  AuthorizationException({
    String message = 'Access denied',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}

class NetworkException extends ApiException {
  NetworkException({
    String message = 'Network error',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}

class ServerException extends ApiException {
  ServerException({
    String message = 'Server error',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}

class ClientException extends ApiException {
  ClientException({
    String message = 'Client error',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}

class UnknownException extends ApiException {
  UnknownException({
    String message = 'Unknown error occurred',
    int? statusCode,
    dynamic originalError,
  }) : super(
          message: message,
          statusCode: statusCode,
          originalError: originalError,
        );
}
