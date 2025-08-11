import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/data/remote_data_source/remote_data_source.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:fpdart/fpdart.dart';

class UserStatusRepoImpl implements UserStatusRepositories {
  final UserStatusRemoteDataSource userStatusRemoteDataSource;
  UserStatusRepoImpl(this.userStatusRemoteDataSource);

  @override
  Future<Either<Failure, String>> addStatus(UserUploadModel status) async {
    try {
      final response = await userStatusRemoteDataSource.addStatus(status);
      if (response == '') {
        throw ServerException('User status not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> deleteStatus(String statusId) async{
        try {
      final response = await userStatusRemoteDataSource.deleteStatus(statusId);
      if (response == '') {
        throw ServerException('User status not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserUploadModel>>> fetchAllStatus() async{
      try {
      final response = await userStatusRemoteDataSource.fetchAllStatus();
      if (response.isEmpty) {
        throw ServerException('User status list not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, UserUploadModel>> fetchStatusById(
      String statusId) async{
           try {
      final response = await userStatusRemoteDataSource.fetchStatusById(statusId);
      if (response == null) {
        throw ServerException('User status not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> updateStatus(UserUploadModel status) async{
            try {
      final response = await userStatusRemoteDataSource.updateStatus(status);
      if (response == '') {
        throw ServerException('User status not found');
      }
      return right(response);
    } catch (error) {
      throw left(ServerException(error.toString()));
    }
  }
}
