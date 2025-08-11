import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class AddStatus implements Usecase<String, UserUploadModel> {
  final UserStatusRepositories userStatusRepositories;
  AddStatus(this.userStatusRepositories);
  @override
  Future<Either<Failure, String>> call(UserUploadModel status) async {
    try {
      return await userStatusRepositories.addStatus(status);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
