import 'package:blog_app/core/common/widgets/card.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/capitalise.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/auth/presentation/pages/signIn.dart';
import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/container.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:blog_app/features/product/presentation/pages/product_details.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/presentation/bloc/status_bloc.dart';
import 'package:blog_app/features/user_status/presentation/pages/status_details.dart';
import 'package:blog_app/features/user_status/presentation/widgets/bottom_sheet.dart';
import 'package:blog_app/features/user_status/presentation/widgets/user_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<UserUploadModel> statusList;

  @override
  void initState() {
    context.read<StatusBloc>().add(FetchStatusList());
    fetchProductList();
    super.initState();
  }

  void fetchProductList() async {
    final bloc = context.read<ProductBloc>();
    bloc.add(FetchProductList(''));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message.toString())));
        } else if (state is AuthSuccess) {
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const SignIn()));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.onSecondary,
          appBar: CommonAppBar(
            title: 'Hi, ${toTitleCase(SharedPrefs.getUserName() ?? '')}!',
            child: BlocConsumer<StatusBloc, StatusState>(
              listener: (context, state) {
                if (state is UserStatusFailure) {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                if (state is UserStatusLoading) {
                  return const Loader();
                }
                if (state is UserStatusSuccessUserDataList) {
                  statusList = state.dataList;
                  return SizedBox(
                      height: SizeUtils.screenHeight(context) * 0.12,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: statusList.length + 1,
                          itemBuilder: (BuildContext context, int index) {
                            // Last index: Show special "Add Status" or placeholder
                            if (index == statusList.length) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () async {
                                    // Handle 'add status' or similar

                                    await showUploadOptionBottomSheet(context);
                                  },
                                  child: UserStatusAvatar(
                                    lastIndex: true,
                                    radius:
                                        SizeUtils.screenHeight(context) * 0.045,
                                    initials: '', // or "Add"
                                    imageUrl: '', // or some asset
                                    statusColor: Colors.grey,
                                  ),
                                ),
                              );
                            }

                            // Normal item
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                onTap: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => StatusDetail(
                                          statusId:
                                              statusList[index].statusId ?? ''),
                                    ),
                                  );

                                  // Safely refresh after coming back
                                  // if (!mounted) return;
                                  // if (result == true) {
                                  //   context
                                  //       .read<StatusBloc>()
                                  //       .add(FetchStatusList());
                                  // }
                                },
                                child: UserStatusAvatar(
                                  lastIndex: false,
                                  radius:
                                      SizeUtils.screenHeight(context) * 0.045,
                                  initials: (statusList[index].caption !=
                                                  null &&
                                              statusList[index]
                                                      .caption!
                                                      .length >
                                                  10
                                          ? '${statusList[index].caption?.substring(0, 10)}...'
                                          : statusList[index].caption) ??
                                      "",
                                  imageUrl: statusList[index].fileUrl,
                                  statusColor:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            );
                          }));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          body: Expanded(
            child: Builder(builder: (context) {
              return Column(
                children: [
                  BlocConsumer<ProductBloc, ProductState>(
                    listener: (context, state) {
                      if (state is ProductStateFailure) {
                        print('error in fetching product');
                      }
                    },
                    builder: (context, state) {
                      if (state is ProductStateSuccessUserDataList) {
                        return Container(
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
                                      'Affordable Quality, All in One Place',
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
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductDetails(
                                                          productId: state
                                                                  .dataList[
                                                                      index]
                                                                  .productId ??
                                                              '',
                                                          productCategory: state
                                                              .dataList[index]
                                                              .category)));
                                        },
                                        child: CommonCard(
                                            text: state.dataList[index].title,
                                            imageUrl: state.dataList[index]
                                                    .productImages.isEmpty
                                                ? ''
                                                : state.dataList[index]
                                                    .productImages[0]),
                                      );
                                    }),
                              )
                            ],
                          ),
                        );
                      }
                      return const Center(
                        child: Text('No Product Data Found'),
                      );
                    },
                  ),
                  const Height(
                    height: 8,
                  ),
                  Expanded(
                    child: CommonContainer(
                      cardText: 'Aaadhar card',
                      isGridView: true,
                      height: SizeUtils.screenHeight(context) * 0.4,
                      width: SizeUtils.screenWidth(context),
                      headingText: 'Explore Our Services',
                      imageUrl: 'assets/images/logo.jpg',
                    ),
                  ),
                  const Height(
                    height: 8,
                  ),
                  SizedBox(
                    height: SizeUtils.screenHeight(context) * 0.066,
                    width: SizeUtils.screenWidth(context),
                    child: Image.asset(
                      'assets/images/logo.jpg',
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              );
            }),
          ),
        );
      },
    );
  }
}
