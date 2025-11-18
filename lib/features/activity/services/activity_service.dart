/// Activity service handles API calls
import 'package:dio/dio.dart';
import '../models/activity_request.dart';
import '../models/activity_response.dart';

class ActivityService {
  final Dio _dio;

  ActivityService(this._dio);

  /// Get all activities with optional filters
  Future<List<ActivityResponse>> getActivities({
    String? requestingUserId,
    int? genderFilter,
    int? minAge,
    int? maxAge,
    String? from,
    String? to,
  }) async {
    final response = await _dio.get(
      '/api/Activities',
      queryParameters: {
        if (requestingUserId != null) 'RequestingUserId': requestingUserId,
        if (genderFilter != null) 'GenderFilter': genderFilter,
        if (minAge != null) 'MinAge': minAge,
        if (maxAge != null) 'MaxAge': maxAge,
        if (from != null) 'From': from,
        if (to != null) 'To': to,
      },
    );
    final List<dynamic> data = response.data as List<dynamic>;
    return data
        .map((item) => ActivityResponse.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Get activity by ID
  Future<ActivityResponse> getActivity(String activityId) async {
    final response = await _dio.get('/api/Activities/$activityId');
    return ActivityResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Create new activity
  Future<ActivityResponse> createActivity(
    CreateActivityRequest request,
  ) async {
    final response = await _dio.post(
      '/api/Activities',
      data: request.toJson(),
    );
    return ActivityResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Update activity
  Future<ActivityResponse> updateActivity(
    String activityId,
    UpdateActivityRequest request,
  ) async {
    final response = await _dio.put(
      '/api/Activities/$activityId',
      data: request.toJson(),
    );
    return ActivityResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Delete activity
  Future<void> deleteActivity(String activityId) async {
    await _dio.delete('/api/Activities/$activityId');
  }

  /// Get user's activities
  Future<List<ActivityResponse>> getMyActivities() async {
    final response = await _dio.get('/api/Activities/mine');
    final List<dynamic> data = response.data as List<dynamic>;
    return data
        .map((item) => ActivityResponse.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Get activities user is participating in
  Future<List<ActivityResponse>> getParticipatingActivities() async {
    final response = await _dio.get('/api/Activities/participating');
    final List<dynamic> data = response.data as List<dynamic>;
    return data
        .map((item) => ActivityResponse.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
