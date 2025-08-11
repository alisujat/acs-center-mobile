part of 'address_bloc.dart';

@immutable
sealed class AddressEvent {}

class AddAddressEvent extends AddressEvent {
  final Address address;
  AddAddressEvent(this.address);
}

class ReadAllAddress extends AddressEvent {
  ReadAllAddress();
}
