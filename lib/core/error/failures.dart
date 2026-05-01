class Failure implements Exception {
  final String message;

  const Failure(this.message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache failure']) : super(message);
}
