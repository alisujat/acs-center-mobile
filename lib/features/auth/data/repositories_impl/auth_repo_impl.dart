import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/auth/data/data_source/auth_remote_datasource.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepoImpl implements AuthRepositories {
  final AuthRemoteDatasource remoteDatasource;
  AuthRepoImpl(this.remoteDatasource);
  @override
  Future<Either<Failure, UserCredential>> signInWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      final userData = await remoteDatasource.signInWithEmailAndPassword(
          email: email, password: password);
      return right(userData);
    } on FirebaseAuthException catch (e) {
      return left(Failure(e.message ?? 'Firebase auth error'));
    } catch (error) {
      throw ServerException(error.toString());
    }
  }

  @override
  Future<Either<Failure, String>> signUpWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      final userData = await remoteDatasource.signUpWithEmailAndPassword(
          email: email, password: password);
      return right(userData);
    }on FirebaseAuthException catch (e) {
      throw left(Failure(e.message.toString()));
    }
  }
  
  @override
  Future<Either<Failure, UserCredential>> signInWithGoogle() async{
      try {
      final userData = await remoteDatasource.signInWithGoogle();
      return right(userData);
    }on FirebaseAuthException catch (e) {
      throw left(Failure(e.message.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> signOut() async{
      try {
      final userData = await remoteDatasource.signOut();
      return right(userData);
    }on FirebaseAuthException catch (e) {
      throw left(Failure(e.message.toString()));
    }
  }
}
