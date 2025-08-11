import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/no_data_found.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/features/address/presentation/bloc/address_bloc.dart';
import 'package:blog_app/features/address/presentation/pages/address.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Buy extends StatefulWidget {
  final Map<String, dynamic> productDetails;
  const Buy({required this.productDetails, super.key});

  @override
  State<Buy> createState() => _BuyState();
}

class _BuyState extends State<Buy> {
  String addressField = '';
  @override
  void initState() {
    context.read<AddressBloc>().add(ReadAllAddress());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(widget.productDetails['imageUrl']);
    return Scaffold(
      appBar: const CommonAppBar(title: 'Buy Now'),
      body: Column(
        children: [
          Container(
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16)),
                  color: Theme.of(context).colorScheme.onSecondary),
              width: SizeUtils.screenWidth(context),
              height: SizeUtils.screenHeight(context) * 0.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlocConsumer<AddressBloc, AddressState>(
                    listener: (context, state) {
                      if (state is AddressFailure) {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      if (state is AddressAddressList) {
                        return SizedBox(
                          height: SizeUtils.screenHeight(context) * 0.1,
                          width: SizeUtils.screenWidth(context),
                          child: ListView.builder(
                              itemCount: state.address.length,
                              itemBuilder: (context, index) {
                                final data = state.address[index];
                                addressField =
                                    '${data.street}, House No/Apartment ${data.apartmentNo}, ${data.locality}, ${data.city}, ${data.state}, ${data.postalCode}';
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      left: 32.0, right: 32, top: 24),
                                  child: Text(addressField),
                                );
                              }),
                        );
                      }
                      return const NoDataFound();
                    },
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                        left: 24.0,
                        right: 32,
                        bottom: addressField != '' ? 24 : 10),
                    child: TextButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const AddressScreen()));
                        },
                        child: Text(
                          addressField == ''
                              ? 'Add New Delivery Address'
                              : 'Change Delivery Address',
                          style: const TextStyle(
                              decoration: TextDecoration.underline),
                        )),
                  ),
                ],
              )),

          SizedBox(
            width: SizeUtils.screenWidth(context),
            height: SizeUtils.screenHeight(context) * 0.3,
            child: Row(
              children: [
                Text(widget.productDetails['title'])
                // SizedBox(
                // child: Image.network(
                //     widget.productDetails['imageUrl'] as String))
              ],
            ),
          )
          // SizedBox(width: 600, height: 300, child: PaymentScreen())
        ],
      ),
    );
  }
}
