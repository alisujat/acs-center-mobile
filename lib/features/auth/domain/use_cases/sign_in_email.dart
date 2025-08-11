import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';

class UserSignInWithGoogle implements Usecase<UserCredential, void > {
  final AuthRepositories authRepositories;
  UserSignInWithGoogle(this.authRepositories);
  @override
  Future<Either<Failure, UserCredential>> call(Null) async {
    return await authRepositories.signInWithGoogle();
  }
}
