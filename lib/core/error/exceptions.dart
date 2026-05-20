class NoConnectivityException implements Exception {
  const NoConnectivityException([this.message = 'No internet connection']);
  final String message;
  @override
  String toString() => 'NoConnectivityException: $message';
}

class ApiException implements Exception {
  const ApiException({required this.statusCode, required this.message});
  final int? statusCode;
  final String message;
  @override
  String toString() => 'ApiException($statusCode): $message';
}

class CacheException implements Exception {
  const CacheException([this.message = 'Cache error']);
  final String message;
  @override
  String toString() => 'CacheException: $message';
}
