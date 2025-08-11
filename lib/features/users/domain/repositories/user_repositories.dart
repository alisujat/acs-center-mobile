import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/users/data/model/user_model.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class UserRepositories {
  Future<Either<Failure, UserModel>> createUser(
      {required String name,
      required String email,
      required String phone,
      String profile,
      DateTime lastLoginAt,
      required bool isActive,
      required String role,
      String about,
      int? loginCount
      });
}

