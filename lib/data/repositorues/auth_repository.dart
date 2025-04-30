import 'dart:async';

import 'package:custom_library/core/errors/failure.dart';
import 'package:custom_library/data/models/user_model.dart';
import 'package:custom_library/domain/entities/ueser_entity.dart';
import 'package:custom_library/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

  @override
  Future<Either<Failure, UserEntity>> signUpWithPassword(String email, String password) async {
    try {
      final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;

      if (user == null) {
        return Left(NetworkFailure(error: 'User not found'));
      }

      return Right(UserModel.fromFirebaseUser(user));
    } on FirebaseAuthException catch (error) {
      return Left(NetworkFailure(error: error.message));
    } catch (error) {
      return Left(NetworkFailure(error: error.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final account = await _googleSignIn.signIn();

      if (account == null) {
        return Left(NetworkFailure(error: 'Google sign-in cancelled'));
      }

      final googleAuth = await account.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

      final user = userCredential.user;

      if (user == null) {
        return Left(NetworkFailure(error: 'User not found'));
      }

      return Right(UserModel.fromFirebaseUser(user));
    } on FirebaseAuthException catch (error) {
      return Left(NetworkFailure(error: error.message));
    } catch (error) {
      return Left(NetworkFailure(error: error.toString()));
    }
  }

  @override
  Stream<UserEntity?> get userStream => FirebaseAuth.instance.userChanges().transform(
        StreamTransformer.fromHandlers(
          handleData: _userHandle,
        ),
      );

  void _userHandle(User? firebaseUser, EventSink<UserEntity?> userSink) {
    if (firebaseUser == null) {
      userSink.add(null);
    } else {
      userSink.add(UserModel.fromFirebaseUser(firebaseUser));
    }
  }

  @override
  bool get isAuthed => user != null;

  @override
  UserEntity? get user {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return null;
    }
    return UserModel.fromFirebaseUser(user);
  }
}
