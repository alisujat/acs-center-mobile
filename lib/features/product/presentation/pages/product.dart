// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:blog_app/features/product/presentation/pages/add_product.dart';
import 'package:blog_app/features/product/presentation/pages/product_details.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final String fullText = 'Greay boat earphones for everyone';
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    fetchProductList();
    super.initState();
  }

  void fetchProductList() async {
    final bloc = context.read<ProductBloc>();
    bloc.add(FetchProductList(''));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'ACS Store'),
      body: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is ProductStateFailure) {
            print(state.message);
          }
        },
        builder: (context, state) {
          if (state is ProductStateLoading) {
            return const Loader();
          }
          if (state is ProductStateSuccessUserDataList) {
            return SizedBox(
              width: SizeUtils.screenWidth(context),
              height: SizeUtils.screenHeight(context),
              child: Stack(
                children: [
                  GridView.builder(
                      itemCount: state.dataList.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      padding: const EdgeInsets.all(8),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // 2 items per row
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.55, // Adjust for height vs width
                      ),
                      itemBuilder: (context, index) => Card(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => ProductDetails(
                                          productId:
                                              state.dataList[index].productId ??
                                                  '',
                                          productCategory:
                                              state.dataList[index].category,
                                        )));
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  state.dataList[index].productImages.isNotEmpty
                                      ? CarouselSlider(
                                          items: state
                                              .dataList[index].productImages
                                              .map((image) {
                                            return Builder(
                                              builder: (BuildContext context) {
                                                return ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.network(
                                                    image,
                                                    fit: BoxFit.cover,
                                                    width:
                                                        MediaQuery.of(context)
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
                                        )
                                      : const Expanded(
                                          child: Center(
                                              child: Text('No Preview Image')),
                                        ),
                                  const Height(
                                    height: 8,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                            decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            width:
                                                SizeUtils.screenWidth(context) *
                                                    0.2,
                                            height: 30,
                                            child: Center(
                                              child: ReusableText(
                                                  text:
                                                      "${((double.parse(state.dataList[index].discount) / double.parse(state.dataList[index].price)) * 100).toInt()}% off"),
                                            )),
                                        const Padding(
                                          padding: EdgeInsets.only(right: 8.0),
                                          child: Text('Best Price'),
                                        )
                                      ],
                                    ),
                                  ),
                                  const Height(
                                    height: 2,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Row(
                                      children: [
                                        Text(
                                            '\u20B9${state.dataList[index].price}'),
                                        const SizedBox(
                                          width: 16,
                                        ),
                                        Text(
                                          '₹${int.parse(state.dataList[index].price) + int.parse(state.dataList[index].discount)}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white, // Text color
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationThickness: 3,
                                            decorationColor: Colors
                                                .red, // Line-through color
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      child: Text(
                                        state.dataList[index].title.length > 20
                                            ? '${state.dataList[index].title.substring(0, 20)}...'
                                            : state.dataList[index].title,
                                        style: const TextStyle(fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                          )),
                  Positioned(
                      top: SizeUtils.screenHeight(context) * 0.65,
                      left: SizeUtils.screenWidth(context) * 0.05,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                CommonContainer(
                                    title: 'Add Product',
                                    onClick: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const AddProduct()));
                                    }),
                                const SizedBox(
                                  width: 16,
                                ),
                                CommonContainer(
                                    title: 'Payments', onClick: () {}),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                CommonContainer(
                                    title: 'Orders', onClick: () {}),
                                const SizedBox(
                                  width: 16,
                                ),
                                CommonContainer(title: 'Cart', onClick: () {}),
                              ],
                            ),
                          )
                        ],
                      ))
                ],
              ),
            );
          }
          return const Center(
            child: Text('No Data Found'),
          );
        },
      ),
    );
  }
}

class CommonContainer extends StatelessWidget {
  final String title;
  final VoidCallback onClick;
  const CommonContainer({
    super.key,
    required this.title,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSecondary,
            // color: Colors.white,
            borderRadius: BorderRadius.circular(32)),
        width: SizeUtils.screenWidth(context) * 0.4,
        height: SizeUtils.screenHeight(context) * 0.06,
        child: Center(
            child: ReusableText(
          text: title,
          fontWeight: FontWeight.w500,
        )),
      ),
    );
  }
}
