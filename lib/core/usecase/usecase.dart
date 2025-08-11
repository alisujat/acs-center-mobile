import 'package:blog_app/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class Usecase<succesType, Params> {
  Future<Either<Failure, succesType>> call(Params params);
}
