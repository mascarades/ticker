sealed class Failure {
  const Failure();
}

class NotFoundFileFailure extends Failure {}

class SerializationFailure extends Failure {}

class UnauthorizedFailure extends Failure {}

class NetworkFailure<T> extends Failure {
  const NetworkFailure({
    required this.error,
  });

  final T? error;
}
