import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';

class UserSignIn implements Usecase<UserCredential, SignInParams> {
  final AuthRepositories authRepositories;
  UserSignIn(this.authRepositories);
  @override
  Future<Either<Failure, UserCredential>> call(SignInParams? userSignIn) async {
    return await authRepositories.signInWithEmailAndPassword(
        email: userSignIn!.email,
        password: userSignIn.password);
  }
}

class SignInParams {
  final String email;
  final String password;
  SignInParams(this.email, this.password);
}
