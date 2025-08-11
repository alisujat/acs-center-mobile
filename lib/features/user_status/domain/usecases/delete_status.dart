import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class DeleteStatusUseCase implements Usecase<String, String> {
  final UserStatusRepositories userStatusRepositories;
  DeleteStatusUseCase(this.userStatusRepositories);
  @override
  Future<Either<Failure, String>> call(String statusId) async {
    try {
      return await userStatusRepositories.deleteStatus(statusId);
    } catch (error) {
      throw ServerException(error.toString());
    }
  }
}
