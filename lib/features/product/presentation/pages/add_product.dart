import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/bottom_navbar.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/picker.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/common/widgets/textfield.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/product/data/model/product.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  List<String> productImage = [];
  late bool dismissVisiblity;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _productName = TextEditingController();
  final TextEditingController _producDescription = TextEditingController();
  final TextEditingController _stock = TextEditingController();
  final TextEditingController _price = TextEditingController();
  final TextEditingController _discount = TextEditingController();
  String category = '';

  int progress = 0;
  void _filePick() async {
    final file = await uploadImage();
    if (file != '') {
      productImage.add(file);
      if (productImage.length == 3) progress = 1;
      setState(() {});
    }
  }

  @override
  void initState() {
    dismissVisiblity = true;
    super.initState();
  }

  void addProduct() {
    if (_formKey.currentState!.validate()) {
      final bloc = context.read<ProductBloc>();
      final productData = ProductModel(
        userId: SharedPrefs.getUserId() ?? '',
        title: _productName.text,
        description: _producDescription.text,
        category: category,
        productImages: productImage,
        price: _price.text,
        discount: _discount.text,
        stocks: _stock.text,
        isAvailable: true,
      );
      bloc.add(AddProductEvent(product: productData));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSecondary,
      appBar: const CommonAppBar(title: 'Add Product'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: BlocConsumer<ProductBloc, ProductState>(
              listener: (context, state) {
                if (state is ProductStateFailure) {
                  print(state.message);
                }
              },
              builder: (context, state) {
                if (state is ProductStateLoading) {
                  return const Loader();
                }
                if (state is ProductStateSuccessMessage) {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const BottomNavBarScreen(
                            index: 1,
                          )));
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 20),
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment
                                .center, // Ensures all children are centered
                            children: [
                              SizedBox(
                                height: 50,
                                width: 50,
                                child: CircularProgressIndicator(
                                  value: progress / 3,
                                  strokeWidth: 2,
                                  backgroundColor: Colors.grey,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ),
                              Text(
                                '$progress/3',
                                style: const TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'Add Product Details',
                                fontWeight: FontWeight.bold,
                              ),
                              ReusableText(
                                text: 'Enter your product details here',
                                fontSize: 12,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const Height(
                      height: 16,
                    ),
                    if (dismissVisiblity)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color.fromARGB(38, 158, 158, 158),
                        ),
                        width: SizeUtils.screenWidth(context) * 0.9,
                        height: SizeUtils.screenHeight(context) * 0.18,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const ReusableText(
                                text: 'Need Help?',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              const ReusableText(
                                text:
                                    'Let us assist you in adding your product',
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                              ),
                              const Height(
                                height: 16,
                              ),
                              Row(
                                children: [
                                  ElevatedButton(
                                    style: ButtonStyle(
                                      shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              8), // e.g. 12.0
                                        ),
                                      ),
                                    ),
                                    onPressed: () {},
                                    child: const Text(
                                        'Contact virtual assistance'),
                                  ),
                                  TextButton(
                                      onPressed: () {
                                        setState(() {
                                          dismissVisiblity = false;
                                        });
                                      },
                                      child: const Text('Dismiss'))
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (dismissVisiblity) const Height(),
                    const ReusableText(
                      text: 'Add Product Images',
                      fontWeight: FontWeight.bold,
                    ),
                    const ReusableText(
                      text:
                          'Add upto 3 images, first image is your product cover image that will be highlited everywhere',
                      fontSize: 12,
                    ),
                    const Height(),
                    SizedBox(
                        width: SizeUtils.screenWidth(context),
                        height: SizeUtils.screenHeight(context) * 0.1,
                        child: ListView.builder(
                          itemCount: productImage.length < 3
                              ? productImage.length + 1
                              : 3,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            if (index < productImage.length) {
                              // Show uploaded image
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        const Color.fromARGB(38, 158, 158, 158),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  width: SizeUtils.screenWidth(context) * 0.2,
                                  height: SizeUtils.screenHeight(context) * 0.2,
                                  child: Image.network(
                                    productImage[index],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            } else {
                              // Show "+" button if less than 3
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: GestureDetector(
                                  onTap: _filePick,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          38, 158, 158, 158),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    width: SizeUtils.screenWidth(context) * 0.2,
                                    height:
                                        SizeUtils.screenHeight(context) * 0.2,
                                    child: const Icon(Icons.add),
                                  ),
                                ),
                              );
                            }
                          },
                        )),
                    const Height(),
                    const ReusableText(
                      text: 'Enter Product Details',
                      fontWeight: FontWeight.bold,
                    ),
                    const Height(
                      height: 16,
                    ),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        // border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                            value: 'electronics', child: Text('Electronics')),
                        DropdownMenuItem(
                            value: 'fashion', child: Text('Fashion')),
                        DropdownMenuItem(value: 'books', child: Text('Books')),
                        DropdownMenuItem(
                            value: 'furniture', child: Text('Furniture')),
                        DropdownMenuItem(value: 'toys', child: Text('Toys')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          category = value;
                        }
                        setState(() {
                          progress = 2;
                        });
                      },
                    ),
                    const Height(
                      height: 8,
                    ),
                    CommonTextField(
                        label: 'Product Name',
                        controller: _productName,
                        keyboardType: TextInputType.text),
                    const Height(
                      height: 8,
                    ),
                    CommonTextField(
                        label: 'Description',
                        controller: _producDescription,
                        keyboardType: TextInputType.text),
                    const Height(
                      height: 8,
                    ),
                    CommonTextField(
                        label: 'Price',
                        controller: _price,
                        keyboardType: TextInputType.number),
                    const Height(
                      height: 8,
                    ),
                    CommonTextField(
                        label: 'Discount(Help to attract customers)',
                        controller: _discount,
                        keyboardType: TextInputType.number),
                    const Height(
                      height: 8,
                    ),
                    CommonTextField(
                        label: 'Stock Count',
                        controller: _stock,
                        keyboardType: TextInputType.number),
                    const Height(
                      height: 16,
                    ),
                    SizedBox(
                      width: SizeUtils.screenWidth(context),
                      height: SizeUtils.screenWidth(context) * 0.13,
                      child: ElevatedButton(
                          onPressed: addProduct,
                          child: const Text('Add Product')),
                    ),
                    const Height(
                      height: 16,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
