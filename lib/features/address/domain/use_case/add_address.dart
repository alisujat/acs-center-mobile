import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:blog_app/features/address/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class AddAddressUseCase implements Usecase<String, Address> {
  final AddressRepository addressRepository;
  AddAddressUseCase(this.addressRepository);

  @override
  Future<Either<Failure, String>> call(Address address) {
    try {
      final response = addressRepository.addAddress(address: address);
      return response;
    } catch (error) {
      throw left(error.toString());
    }
  }
}
