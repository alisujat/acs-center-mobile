import 'package:blog_app/core/errors/failure.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepositories {

  // register funtion
  Future<Either<Failure, String>> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });

    // register funtion
  Future<Either<Failure, UserCredential>> signInWithGoogle();

  Future<Either<Failure, String>> signOut();

  // login funtion
  Future<Either<Failure, UserCredential>> signInWithEmailAndPassword({
    required String email,
    required String password
  });
}