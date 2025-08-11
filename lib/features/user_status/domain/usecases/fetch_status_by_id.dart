import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class FetchStatusByIdUserCase implements Usecase<UserUploadModel, String> {
  final UserStatusRepositories userStatusRepositories;
  FetchStatusByIdUserCase(this.userStatusRepositories);
  @override
  Future<Either<Failure, UserUploadModel>> call(String statusId) async {
    try {
      return await userStatusRepositories.fetchStatusById(statusId);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
