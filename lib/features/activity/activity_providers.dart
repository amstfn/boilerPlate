/// Activity feature providers
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:boilerplate/shared/api/api_client.dart';
import 'services/activity_service.dart';
import 'repositories/activity_repository.dart';

part 'activity_providers.g.dart';

@riverpod
ActivityService activityService(ActivityServiceRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ActivityService(dio);
}

@riverpod
ActivityRepository activityRepository(ActivityRepositoryRef ref) {
  final service = ref.watch(activityServiceProvider);
  return ActivityRepository(service);
}
