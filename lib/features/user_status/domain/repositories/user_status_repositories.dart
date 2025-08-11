import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class UserStatusRepositories {
  Future<Either<Failure, String>> addStatus(UserUploadModel status);
  Future<Either<Failure, String>> deleteStatus(String statusId);
  Future<Either<Failure, String>> updateStatus(UserUploadModel status);
  Future<Either<Failure, UserUploadModel>> fetchStatusById(String statusId);
  Future<Either<Failure, List<UserUploadModel>>> fetchAllStatus();
}
