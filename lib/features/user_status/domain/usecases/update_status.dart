import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UpdateStatusUserCase implements Usecase<String, UserUploadModel> {
  final UserStatusRepositories userStatusRepositories;
  UpdateStatusUserCase(this.userStatusRepositories);
  @override
  Future<Either<Failure, String>> call(UserUploadModel status) async {
    try {
      return await userStatusRepositories.updateStatus(status);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
