/// [Failure] class to handle domain-level errors globally across the app.
abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

/// [ServerFailure] for API related errors (4xx, 5xx).
class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(String message, {this.statusCode}) : super(message);
}

/// [NetworkFailure] for connectivity issues (No Internet).
class NetworkFailure extends Failure {
  const NetworkFailure([String message = "No Internet Connection"])
    : super(message);
}

/// [CacheFailure] for local database/storage errors.
class CacheFailure extends Failure {
  const CacheFailure([String message = "Cache Error"]) : super(message);
}

/// [ParsingFailure] when JSON parsing or modeling fails.
class ParsingFailure extends Failure {
  const ParsingFailure([String message = "Data Parsing Error"])
    : super(message);
}

/// [UnknownFailure] for any unexpected runtime errors.
class UnknownFailure extends Failure {
  const UnknownFailure([String message = "An unexpected error occurred"])
    : super(message);
}
