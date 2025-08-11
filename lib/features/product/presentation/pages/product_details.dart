import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/card.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/rating_indicator.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/delevery_date.dart';
import 'package:blog_app/features/order/presentation/pages/buy.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatefulWidget {
  final String productId;
  final String productCategory;
  const ProductDetails(
      {super.key, required this.productId, required this.productCategory});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int itemsCount = 1;
  @override
  void initState() {
    context.read<ProductBloc>().add(FetchProductAndProductListEvent(
        productId: widget.productId, category: widget.productCategory));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSecondary,
      appBar: const CommonAppBar(title: 'Product Details'),
      body: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is ProductStateFailure) {
            if (kDebugMode) {
              print(state.message);
            }
          }
        },
        builder: (context, state) {
          if (state is ProductStateLoading) {
            return const Loader();
          }

          if (state is FetchProductAndPrductList) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: state.data.category.toUpperCase(),
                      fontSize: 12,
                    ),
                    ReusableText(
                      text: state.data.title,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      children: [
                        ratingWidet(),
                        const SizedBox(
                          width: 8,
                        ),
                        const ReusableText(text: '200'),
                        const SizedBox(
                          width: 8,
                        ),
                        const ReusableText(text: 'ratings')
                      ],
                    ),
                    const Height(
                      height: 16,
                    ),
                    state.data.productImages.isNotEmpty
                        ? Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    SizeUtils.screenWidth(context) * 0.14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: SizeUtils.screenWidth(context) * 0.5,
                                  height:
                                      SizeUtils.screenHeight(context) * 0.25,
                                  child: CarouselSlider(
                                    items:
                                        state.data.productImages.map((image) {
                                      return Builder(
                                        builder: (BuildContext context) {
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: Image.network(
                                              image,
                                              fit: BoxFit.cover,
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                            ),
                                          );
                                        },
                                      );
                                    }).toList(),
                                    options: CarouselOptions(
                                      height: 200.0,
                                      autoPlay: true,
                                      enlargeCenterPage: true,
                                      viewportFraction: 1,
                                      aspectRatio: 16 / 9,
                                      autoPlayInterval:
                                          const Duration(seconds: 3),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                const Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.favorite),
                                    const Height(),
                                    Icon(Icons.share),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : const Expanded(
                            child: Center(child: Text('No Preview Image')),
                          ),
                    const Height(),
                    ReusableText(
                      text: 'Price: \u20B9 ${state.data.price}',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    const Height(
                      height: 4,
                    ),
                    ReusableText(
                      text: state.data.description,
                      fontWeight: FontWeight.normal,
                    ),
                    const Height(
                      height: 8,
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: itemsCount > 1
                              ? () {
                                  itemsCount--;
                                  setState(() {});
                                }
                              : null,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 16,
                              ),
                              Icon(
                                Icons.remove,
                                color:
                                    Theme.of(context).colorScheme.onSecondary,
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        ReusableText(text: itemsCount.toString()),
                        const SizedBox(
                          width: 16,
                        ),
                        GestureDetector(
                          onTap: () {
                            itemsCount++;
                            setState(() {});
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 16,
                              ),
                              Icon(
                                Icons.add,
                                color:
                                    Theme.of(context).colorScheme.onSecondary,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    RichText(
                        text: TextSpan(children: [
                      const TextSpan(
                        text: 'FREE Delivery by',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      const WidgetSpan(
                        child: SizedBox(width: 8), // ← 8 pixels of space
                      ),
                      TextSpan(
                        text: dateConverter(),
                        style:
                            const TextStyle(color: Colors.blue, fontSize: 16),
                      )
                    ])),
                    const SizedBox(
                      width: 8,
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Row(
                        children: [
                          ReusableText(
                            text: 'Fastest Delivery',
                            textColor: Colors.blue,
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Icon(Icons.delivery_dining)
                        ],
                      ),
                    ),
                    const Height(
                      height: 8,
                    ),
                    Center(
                      child: SizedBox(
                        width: SizeUtils.screenWidth(context) * 0.9,
                        child: ElevatedButton(
                            style: const ButtonStyle(
                                backgroundColor:
                                    WidgetStatePropertyAll(Colors.blue)),
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Buy(
                                        productDetails: {
                                          'title': state.data.title,
                                          'description': state.data.description,
                                          'quantity': itemsCount,
                                          'price': state.data.price,
                                          'discount': state.data.discount,
                                          // 'imageUrl':
                                          //     state.data.productImages.first
                                        },
                                      )));
                            },
                            child: const Text(
                              'Buy Now',
                              style: TextStyle(color: Colors.white),
                            )),
                      ),
                    ),
                    const Height(
                      height: 8,
                    ),
                    Container(
                      height: SizeUtils.screenHeight(context) * 0.25,
                      width: SizeUtils.screenWidth(context),
                      color: Theme.of(context).colorScheme.onSecondary,
                      child: Column(
                        children: [
                          const Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'You may also like these similar products',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                              )),
                          // const Height(),
                          Expanded(
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: state.dataList.length,
                                itemBuilder: (context, index) {
                                  return CommonCard(
                                      text: state.dataList[index].title,
                                      imageUrl: state.dataList[index]
                                              .productImages.isEmpty
                                          ? ''
                                          : state.dataList[index]
                                              .productImages[0]);
                                }),
                          )
                        ],
                      ),
                    ),
                    const Height(),
                  ],
                ),
              ),
            );
          }

          return const Center(
            child: Text('No Product Found'),
          );
        },
      ),
    );
  }
}
