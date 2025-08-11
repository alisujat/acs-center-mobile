import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/users/data/data_source/users_remote_data_source.dart';
import 'package:blog_app/features/users/data/model/user_model.dart';
import 'package:blog_app/features/users/domain/repositories/user_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UserRepositoriesImpl implements UserRepositories {
  final UsersRemoteDataSource _usersRemoteDataSource;
  UserRepositoriesImpl(this._usersRemoteDataSource);

  @override
  Future<Either<Failure, UserModel>> createUser({
    required String name,
    required String email,
    required String phone,
    String? profile,
    DateTime? lastLoginAt,
    required bool isActive,
    required String role,
    String? about,
    int? loginCount,
  }) async {
    try {
      final user = await _usersRemoteDataSource.createUser(
          name: name,
          email: email,
          phone: phone,
          isActive: isActive,
          role: role,
          profile: profile ?? '',
          about: about ?? '',
          loginCount: loginCount);
      return right(user);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }
}
