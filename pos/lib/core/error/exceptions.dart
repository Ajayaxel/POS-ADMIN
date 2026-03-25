/// [Exception] classes to handle data-source level errors before they are mapped to [Failure].

/// [ServerException] for API responses (4xx, 5xx).
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

/// [NetworkException] for direct connectivity failures.
class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = "No Internet Connection"]);

  @override
  String toString() => message;
}

/// [CacheException] for local database/storage errors.
class CacheException implements Exception {
  final String message;
  const CacheException([this.message = "Cache Error"]);

  @override
  String toString() => message;
}

/// [ParsingException] when JSON parsing or modeling fails.
class ParsingException implements Exception {
  final String message;
  const ParsingException([this.message = "Data Parsing Error"]);

  @override
  String toString() => message;
}

/// [UnknownException] for any unexpected runtime errors.
class UnknownException implements Exception {
  final String message;
  const UnknownException([this.message = "An unexpected error occurred"]);

  @override
  String toString() => message;
}
