/// Thrown when a remote server returns an error response.
class ServerException implements Exception {
  const ServerException([this.message = 'Server error occurred']);

  final String message;
}

/// Thrown when a network request cannot be completed (no connectivity).
class NetworkException implements Exception {
  const NetworkException([this.message = 'Network connection failed']);

  final String message;
}

/// Thrown when reading from or writing to the local cache fails.
class CacheException implements Exception {
  const CacheException([this.message = 'Cache error occurred']);

  final String message;
}

/// Thrown when an API request returns a 401 Unauthorized response.
class UnauthorizedException implements Exception {
  const UnauthorizedException([this.message = 'Unauthorized access']);

  final String message;
}
