import 'package:custom_library/core/errors/failure.dart';
import 'package:custom_library/domain/entities/ueser_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class AuthRepository {
  Stream<UserEntity?> get userStream;
  UserEntity? get user;
  bool get isAuthed;
  Future<Either<Failure, UserEntity>> signUpWithPassword(String email, String password);
  Future<Either<Failure, UserEntity>> signInWithGoogle();
}
