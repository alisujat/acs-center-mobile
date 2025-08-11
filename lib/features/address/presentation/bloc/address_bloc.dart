import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:blog_app/features/address/domain/use_case/add_address.dart';
import 'package:blog_app/features/address/domain/use_case/read_all_address.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddAddressUseCase addAddressUseCase;
  final ReadAllAddressUseCase readAllAddressUseCase;
  AddressBloc(this.addAddressUseCase, this.readAllAddressUseCase)
      : super(AddressInitial()) {
    on<AddAddressEvent>((event, emit) async {
      emit(AddressLoading());
      try {
        final res = await addAddressUseCase(event.address);
        return res.fold((l) => emit(AddressFailure(l.message.toString())),
            (r) => emit(AddressSuccess(r)));
      } catch (error) {
        throw left(emit(AddressFailure(error.toString())));
      }
    });

    on<ReadAllAddress>((event, emit) async {
      emit(AddressLoading());
      try {
        final res = await readAllAddressUseCase(null);
        return res.fold((l) => emit(AddressFailure(l.message.toString())),
            (r) => emit(AddressAddressList(r)));
      } catch (error) {
        throw left(emit(AddressFailure(error.toString())));
      }
    });
  }
}
