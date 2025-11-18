/// Riverpod providers for auth feature
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:boilerplate/shared/api/api_client.dart';
import 'services/auth_service.dart';
import 'repositories/auth_repository.dart';

part 'auth_providers.g.dart';

@riverpod
AuthService authService(AuthServiceRef ref) {
  final dio = ref.watch(dioClientProvider);
  return AuthService(dio);
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final service = ref.watch(authServiceProvider);
  return AuthRepository(service);
}
