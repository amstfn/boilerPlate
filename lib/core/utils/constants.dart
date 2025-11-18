class AppConstants {
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme_mode';

  // API
  static const String baseUrl = 'https://api.example.com';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Pagination
  static const int defaultPageSize = 20;

  // Debounce
  static const Duration searchDebounce = Duration(milliseconds: 500);

  // Cache
  static const Duration cacheExpiration = Duration(hours: 1);
}
