/// Base configuration and contract for the upcoming Swagger/OpenAPI integration.
///
/// Replace the mock repositories with concrete implementations that use this
/// client once the backend endpoints are ready.
class ApiConfig {
  const ApiConfig({
    this.baseUrl = 'https://api.tierbloom.example.com/v1',
    this.connectTimeout = const Duration(seconds: 15),
  });

  final String baseUrl;
  final Duration connectTimeout;
}

class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ApiException($statusCode): $message';
}
