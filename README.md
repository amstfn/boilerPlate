# Flutter Boilerplate - Feature-Based Architecture

A production-ready Flutter application built with **feature-based modular architecture**, Riverpod for state management, and modern best practices.

## 🎯 Key Features

- ✅ **Feature-Based Architecture**: Each entity (Auth, Activity, User, JoinRequest) is self-contained
- ✅ **Modular & Scalable**: Add new features without modifying existing code
- ✅ **Type-Safe**: Riverpod with code generation for compile-time safety
- ✅ **Clean Error Handling**: Custom exception hierarchy with proper mapping
- ✅ **Automatic Token Management**: Auth interceptor with token refresh
- ✅ **Secure Storage**: flutter_secure_storage for sensitive data
- ✅ **API Integration**: Dio HTTP client with Retrofit support
- ✅ **Navigation**: go_router for type-safe routing
- ✅ **Testing Ready**: Each layer independently testable

## 🏗️ Architecture

This project follows a **feature-based, modular architecture** with clean separation of concerns.

### Directory Structure

```
lib/
├── config/              # App configuration (API base URL, etc.)
├── core/                # Core functionality shared across features
│   ├── exceptions/      # Custom exception classes
│   ├── errors/          # Error handling
│   ├── storage/         # Secure token storage
│   ├── theme/           # App theming
│   └── utils/           # Constants, validators, helpers
├── features/            # Feature modules (self-contained)
│   ├── auth/            # Authentication feature
│   │   ├── models/      # Request/Response DTOs
│   │   ├── services/    # Business logic (API calls)
│   │   ├── repositories/# Error handling & abstraction
│   │   └── auth_providers.dart  # Riverpod providers
│   └── activity/        # Activity/Events feature
│       ├── models/
│       ├── services/
│       ├── repositories/
│       └── activity_providers.dart
├── pages/               # UI screens (consume features)
├── routing/             # Navigation setup
└── shared/              # Shared infrastructure
    ├── api/             # Dio client configuration
    └── interceptors/    # Request interceptors
```

### Layer Architecture

```
┌─────────────────────────────────────┐
│    Pages/UI (Presentation)          │
│  - Consume repositories via Riverpod│
│  - Handle UI state & navigation     │
└──────────────┬──────────────────────┘
               ↓
┌──────────────────────────────────────┐
│  Providers (Dependency Injection)    │
│  - Expose service & repository       │
│  - Riverpod-based                    │
└──────────────┬──────────────────────┘
               ↓
┌──────────────────────────────────────┐
│  Repository (Error Mapping)          │
│  - Maps DioException → ApiException  │
│  - Business logic                    │
└──────────────┬──────────────────────┘
               ↓
┌──────────────────────────────────────┐
│  Service (API Communication)         │
│  - Direct API calls via Dio          │
│  - No error handling                 │
└──────────────┬──────────────────────┘
               ↓
┌──────────────────────────────────────┐
│  Models (Data Transfer)              │
│  - Request/Response DTOs             │
│  - JSON serializable                 │
└─────────────────────────────────────┘
```

## 🚀 Quick Start

### Prerequisites
- Flutter 3.24+
- Dart 3.5+

### Installation

1. **Clone and setup**
```bash
git clone <repository>
cd boilerplate
flutter pub get
```

2. **Generate code**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. **Run the app**
```bash
# Web
flutter run -d chrome

# iOS
flutter run -d ios

# Android
flutter run -d android
```

## 📚 Adding a New Feature

### Example: Create a User Feature

1. **Create models** (`lib/features/user/models/`)
   - `user_response.dart` - DTO for user data
   - `user_request.dart` - DTO for updates

2. **Create service** (`lib/features/user/services/user_service.dart`)
   - Methods: `getProfile()`, `updateProfile()`, etc.
   - Uses Dio client for API calls
   - No error handling

3. **Create repository** (`lib/features/user/repositories/user_repository.dart`)
   - Maps `DioException` → `ApiException`
   - Wraps service calls with error handling

4. **Create providers** (`lib/features/user/user_providers.dart`)
   - Expose service and repository via `@riverpod`

5. **Use in pages** (`lib/pages/profile/profile_page.dart`)
   - Inject repository via `ref.watch(userRepositoryProvider)`
   - Call repository methods

## 🔐 Authentication Flow

1. **Login** → Service calls `/api/auth/login`
2. **Get Tokens** → AuthInterceptor stores tokens in secure storage
3. **Auto-Inject** → AuthInterceptor adds `Authorization: Bearer {token}` to all requests
4. **Token Refresh** → On 401, AuthInterceptor attempts to refresh token
5. **Logout** → On failed refresh, clear storage and redirect to login

## ⚡ API Integration

### Dio Client Setup
Located in `lib/shared/api/api_client.dart`:
- Base URL configuration
- Timeouts and headers
- Logging interceptor (debug mode)
- Auth interceptor (token management)

### Making API Calls
```dart
class ActivityService {
  final Dio dioClient;

  Future<List<ActivityResponse>> getActivities() async {
    final response = await dioClient.get('/api/activities');
    return (response.data as List)
      .map((e) => ActivityResponse.fromJson(e))
      .toList();
  }
}
```

### Error Handling
```dart
class ActivityRepository {
  Future<List<ActivityResponse>> getActivities() async {
    try {
      return await activityService.getActivities();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e); // Maps to specific exception type
    }
  }
}
```

### Exception Types
- `ApiException` - Base exception
- `AuthenticationException` - 401 errors
- `AuthorizationException` - 403 errors
- `ClientException` - 400, 422 errors
- `ServerException` - 5xx errors
- `NetworkException` - Connection issues
- `UnknownException` - Unexpected errors

## 🧪 Testing

### Unit Test Example
```dart
test('auth repository maps DioException correctly', () async {
  final mockService = MockAuthService();
  final repo = AuthRepository(mockService);

  when(mockService.login(username: 'test', password: 'pass'))
    .thenThrow(DioException(
      requestOptions: RequestOptions(path: ''),
      response: Response(statusCode: 401),
    ));

  expect(
    () => repo.login(username: 'test', password: 'pass'),
    throwsA(isA<AuthenticationException>()),
  );
});
```

### Widget Test Example
```dart
testWidgets('login page shows error on failed login', (WidgetTester tester) async {
  final mockRepo = MockAuthRepository();
  when(mockRepo.login(username: 'test', password: 'pass'))
    .thenThrow(AuthenticationException('Invalid credentials'));

  await tester.pumpWidget(
    ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(mockRepo),
      ],
      child: MyApp(),
    ),
  );

  expect(find.text('Invalid credentials'), findsOneWidget);
});
```

## 📖 Documentation

- **[Architecture Guide](ARCHITECTURE.md)** - Detailed architecture documentation
- **[API Integration](API_INTEGRATION_GUIDE.md)** - API endpoint documentation

## 🛠️ Dependencies

```yaml
# State Management
flutter_riverpod: ^2.4.0
riverpod_annotation: ^2.1.0
riverpod_generator: ^2.3.0

# Networking
dio: ^5.4.0
retrofit: ^4.1.0
json_annotation: ^4.8.0
json_serializable: ^6.8.0

# Navigation
go_router: ^13.2.0

# Storage
flutter_secure_storage: ^9.0.0

# Development
build_runner: ^2.4.0
freezed: ^2.4.0
```

## 📝 Best Practices

### DO ✅
- Create self-contained feature modules
- Keep services focused on API communication
- Map exceptions in repositories
- Use providers for dependency injection
- Test each layer independently
- Document public APIs

### DON'T ❌
- Import services directly in pages (use repositories)
- Mix error handling across layers
- Create interdependent features
- Skip tests for core logic
- Use dynamic types instead of DTOs
- Hardcode API URLs (use config)

## 🔄 Migration from Old Structure

This project was refactored from a monolithic `lib/data/` structure:

```diff
- lib/data/api/          → lib/features/*/services/
- lib/data/repository/   → lib/features/*/repositories/
- lib/data/models/       → lib/features/*/models/
+ lib/core/exceptions/   (centralized)
+ lib/shared/api/        (centralized)
+ lib/features/          (organized by entity)
```

## 📊 Code Generation

Generate all required files (models, providers, etc.):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch mode for development:
```bash
flutter pub run build_runner watch
```

Clean generated files:
```bash
flutter pub run build_runner clean
```

## 🐛 Troubleshooting

### Build fails with "missing .g.dart files"
Run: `flutter pub run build_runner build --delete-conflicting-outputs`

### Token refresh not working
Check `lib/shared/interceptors/auth_interceptor.dart` and ensure secure storage is properly configured.

### API calls failing
Verify base URL in `lib/config/app_config.dart` matches your backend.

## 📝 License

Proprietary - All rights reserved

## 👨‍💻 Author

Created as a production-ready Flutter boilerplate with best practices.├── routing/        # Route definitions
├── data/           # Data layer (repositories, models, datasources)
├── domain/         # Domain layer (entities, usecases)
├── presentation/   # Presentation layer (pages, widgets)
└── modules/        # Feature modules (auth, cards, search, profile)
```

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Generate code:
```bash
flutter pub run build_runner build --delete-conflicting-files
```

3. Run the app:
```bash
flutter run
```

## Features

- ✅ Authentication (Login, Register, Logout)
- ✅ Secure session persistence
- ✅ Bottom Navigation with 4 tabs
- ✅ Cards module (CRUD operations)
- ✅ Search with debounce
- ✅ Profile management
- ✅ Offline-first with caching
- ✅ Material 3 design
- ✅ Light/Dark theme
- ✅ Localization support
- ✅ Unit tests

