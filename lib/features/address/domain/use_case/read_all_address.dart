import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:blog_app/features/address/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class ReadAllAddressUseCase implements Usecase<List<Address>, Null> {
  final AddressRepository addressRepository;
  ReadAllAddressUseCase(this.addressRepository);
  @override
  Future<Either<Failure, List<Address>>> call(Null) {
    try {
      final response = addressRepository.readAllAddress();
      return response;
    } catch (error) {
      throw left(error.toString());
    }
  }
}
