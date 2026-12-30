/// API endpoints and persistent storage keys.
abstract final class ApiConfig {
  static const String baseUrl = 'https://axes-server.onrender.com';

  static const Duration connectTimeout = Duration(seconds: 12);
  static const Duration receiveTimeout = Duration(seconds: 15);
}

/// Storage keys used by [SecureStorageService].
abstract final class StorageKeys {
  static const String accessToken = 'axes_access_token';
  static const String refreshToken = 'axes_refresh_token';
  static const String cachedUser = 'axes_cached_user';
  static const String cachedSettings = 'axes_cached_settings';
  static const String hasSeenOnboarding = 'axes_has_seen_onboarding';
}
