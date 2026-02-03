import 'package:custom_library/core/errors/failure.dart' as failure;

typedef ResultOrF<T> = Result<T, failure.Failure>;

sealed class Result<T, E> {
  const Result._();

  factory Result.success(T? value) = Success;
  factory Result.failure(E? error) = Failure;

  TResult when<TResult>({
    required TResult Function(T value) success,
    required TResult Function(E error) failure,
  }) {
    if (this is Success) {
      return success((this as Success).value);
    } else if (this is Failure) {
      return failure((this as Failure).error);
    }
    throw UnimplementedError();
  }
}

class Success<T, E> extends Result<T, E> {
  const Success(this.value) : super._();

  final T? value;
}

class Failure<T, E> extends Result<T, E> {
  const Failure(this.error) : super._();

  final E? error;
}
