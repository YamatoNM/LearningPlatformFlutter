abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server Communication Failure']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No Network Connection Available']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Local Cache / Asset Load Failure']);
}
