/// Activity repository handles business logic
import 'package:dio/dio.dart';
import 'package:boilerplate/core/exceptions/api_exceptions.dart';
import '../models/activity_request.dart';
import '../models/activity_response.dart';
import '../services/activity_service.dart';

class ActivityRepository {
  final ActivityService _service;

  ActivityRepository(this._service);

  /// Get all activities
  Future<List<ActivityResponse>> getActivities({
    String? requestingUserId,
    int? genderFilter,
    int? minAge,
    int? maxAge,
    String? from,
    String? to,
  }) async {
    try {
      return await _service.getActivities(
        requestingUserId: requestingUserId,
        genderFilter: genderFilter,
        minAge: minAge,
        maxAge: maxAge,
        from: from,
        to: to,
      );
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Get activity by ID
  Future<ActivityResponse> getActivity(String activityId) async {
    try {
      return await _service.getActivity(activityId);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Create activity
  Future<ActivityResponse> createActivity(
    CreateActivityRequest request,
  ) async {
    try {
      return await _service.createActivity(request);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Update activity
  Future<ActivityResponse> updateActivity(
    String activityId,
    UpdateActivityRequest request,
  ) async {
    try {
      return await _service.updateActivity(activityId, request);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Delete activity
  Future<void> deleteActivity(String activityId) async {
    try {
      return await _service.deleteActivity(activityId);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Get user's activities
  Future<List<ActivityResponse>> getMyActivities() async {
    try {
      return await _service.getMyActivities();
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  /// Get activities user is participating in
  Future<List<ActivityResponse>> getParticipatingActivities() async {
    try {
      return await _service.getParticipatingActivities();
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
          message: 'Unauthorized',
          statusCode: statusCode,
          originalError: e,
        );
      case 403:
        return AuthorizationException(
          statusCode: statusCode,
          originalError: e,
        );
      case 404:
        return ClientException(
          message: 'Activity not found',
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
