import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AddressRepository{
  Future<Either<Failure, String>> addAddress({required Address address});
  Future<Either<Failure,List<Address>>> readAllAddress();
}