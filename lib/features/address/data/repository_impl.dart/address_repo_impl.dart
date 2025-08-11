import 'package:blog_app/core/errors/exception.dart';
import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:blog_app/features/address/data/remote_data_source.dart/address_remote_source.dart';
import 'package:blog_app/features/address/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class AddressRepoImpl implements AddressRepository {
  final AddressRemoteSource addressRemoteSource;
  AddressRepoImpl(this.addressRemoteSource);

@override
Future<Either<Failure, String>> addAddress({required Address address}) async {
  try {
    final response = await addressRemoteSource.addAddress(address: address);
    if (response == '') {
      throw ServerException('Error in adding Address');
    }
    return right(response);
  } catch (error) {
    return left(Failure(error.toString())); // see fix below
  }
}

  @override
  Future<Either<Failure, List<Address>>> readAllAddress() async{
      try {
    final response = await addressRemoteSource.readAlladdress();
    if (response.isEmpty) {
      throw ServerException('No Address Found');
    }
    return right(response);
  } catch (error) {
    return left(Failure(error.toString())); // see fix below
  }
  }
}
