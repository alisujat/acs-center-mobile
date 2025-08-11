import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class FetchAllStatus implements Usecase<List<UserUploadModel>, Null> {
  final UserStatusRepositories userStatusRepositories;
  FetchAllStatus(this.userStatusRepositories);
  @override
  Future<Either<Failure, List<UserUploadModel>>> call(Null) async {
    try {
      return await userStatusRepositories.fetchAllStatus();
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
