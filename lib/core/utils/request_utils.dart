import 'package:custom_library/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

typedef EitherOrFailure<T> = Either<Failure, T>;
