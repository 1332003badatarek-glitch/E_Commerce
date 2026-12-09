class ServerException implements Exception {
  final String message;
  final int? statusCode;
  const ServerException({required this.message, this.statusCode});
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = "No cached data found"]);
}

class UnauthorizedException implements Exception {
  final String message;
  const UnauthorizedException([
    this.message = "Session expired, please login again",
  ]);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = "Check your internet connection"]);
}
