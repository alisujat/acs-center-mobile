import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UserSignUp implements Usecase<String, SignUpParams> {
  final AuthRepositories authRepositories;
  UserSignUp(this.authRepositories);
  @override
  Future<Either<Failure, String>> call(SignUpParams? userSignUp) async {
    final res = await authRepositories.signUpWithEmailAndPassword(
        email: userSignUp!.email, password: userSignUp.password);
    return res;
  }
}

class SignUpParams {
  final String email;
  final String password;
  SignUpParams(
    this.email,
    this.password,
  );
}
