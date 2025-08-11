import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/google_map.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/common/widgets/textfield.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/address/data/modal/address.dart';
import 'package:blog_app/features/address/presentation/bloc/address_bloc.dart';
import 'package:blog_app/features/order/presentation/pages/buy.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final streetController = TextEditingController();
  final apartmentController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final codeController = TextEditingController();
  final locality = TextEditingController();
  final nearestPointController = TextEditingController();

  Future<void> _openMapAndFillAddress() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MapScreen()),
    );

    if (result != null && result is Map) {
      streetController.text = result['street'] ?? '';
      cityController.text = result['city'] ?? '';
      stateController.text = result['state'] ?? '';
      codeController.text = result['postalCode'] ?? '';
      locality.text = result['locality'] ?? '';
    }
  }

  void addAddress() {
    if (_formKey.currentState!.validate()) {
      final uuid = const Uuid().v4();
      final bloc = context.read<AddressBloc>();
      final data = Address(
        addressId: uuid,
        userId: SharedPrefs.getUserId() ?? '',
        street: streetController.text,
        apartmentNo: apartmentController.text,
        locality: locality.text,
        city: cityController.text,
        state: stateController.text,
        postalCode: codeController.text,
        nearestPoint: nearestPointController.text,
      );
      bloc.add(AddAddressEvent(data));
    }
  }

  @override
  void dispose() {
    streetController.dispose();
    apartmentController.dispose();
    cityController.dispose();
    stateController.dispose();
    codeController.dispose();
    nearestPointController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'Address'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: BlocConsumer<AddressBloc, AddressState>(
          listener: (context, state) {
            if (state is AddressFailure) {
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is AddressLoading) {
              return const Loader();
            }

            if (state is AddressSuccess) {
              SchedulerBinding.instance.addPostFrameCallback((_) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.message)));
                Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const Buy(
                            productDetails: {},
                          )),
                );
              });
            }
            return SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Height(
                      height: 32,
                    ),
                    const ReusableText(
                      text: 'Add Your Delivery Address',
                      fontSize: 18,
                    ),
                    const Height(
                      height: 32,
                    ),
                    CommonTextField(
                        controller: streetController, label: 'Street'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(
                        controller: apartmentController,
                        label: 'Apartment/House No'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(controller: locality, label: 'Locality'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(controller: cityController, label: 'City'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(
                        controller: stateController, label: 'State'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(
                        controller: codeController, label: 'Postal Code'),
                    const Height(
                      height: 16,
                    ),
                    CommonTextField(
                        controller: nearestPointController,
                        label: 'Nearest Point'),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _openMapAndFillAddress,
                      child: const Text("Pick Address from Google Map"),
                    ),
                    ElevatedButton(
                      onPressed: addAddress,
                      child: const Text("Save Address"),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
