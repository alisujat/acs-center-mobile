import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/users/data/model/user_model.dart';
import 'package:blog_app/features/users/domain/repositories/user_repositories.dart';
import 'package:fpdart/fpdart.dart';

class CreateUserUseCase implements Usecase<UserModel, UserParams> {
  final UserRepositories _userRepositories;
  CreateUserUseCase(this._userRepositories);
  @override
  Future<Either<Failure, UserModel>> call(UserParams user) async {
    return await _userRepositories.createUser(
        name: user.name,
        email: user.email,
        phone: user.phone,
        profile: user.profile,
        isActive: user.isActive,
        role: user.role,
        about: user.about ?? '',
        );
  }
}

class UserParams {
  final String name;
  final String email;
  final String phone;
  final String profile;
  final bool isActive;
  final String role;
  final String? about;
  UserParams(this.name, this.email, this.phone, this.profile, this.isActive,
      this.role, this.about);
}
