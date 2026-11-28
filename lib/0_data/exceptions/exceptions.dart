class ServerException implements Exception {
  const ServerException(this.message);
  final String message;
}

class CacheException implements Exception {}

class FormatException implements Exception {
  const FormatException(this.message);

  final String message;
}
