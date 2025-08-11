import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UserSignOut implements Usecase<String, void > {
  final AuthRepositories authRepositories;
  UserSignOut(this.authRepositories);
  @override
  Future<Either<Failure, String>> call(Null) async {
    return await authRepositories.signOut();
  }
}
