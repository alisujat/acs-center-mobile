import 'package:blog_app/core/common/widgets/bottom_navbar.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/capitalise.dart';
import 'package:blog_app/core/utils/date_to_time.dart';
import 'package:blog_app/features/user_status/presentation/bloc/status_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusDetail extends StatefulWidget {
  final String statusId;
  const StatusDetail({super.key, required this.statusId});

  @override
  State<StatusDetail> createState() => _StatusDetailState();
}

class _StatusDetailState extends State<StatusDetail> {
  late String userImage;
  late List<Map<String, dynamic>> userList;

  @override
  void initState() {
    userImage = '';
    userList = [];
    readStatusData();
    super.initState();
  }

  void getUserImage(userData) async {
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(userData.userId)
        .get();
    userImage = userDoc.data()?['profile'] ?? '';
    fetchSeenUsers(userData.statusSeenBy);
    if (mounted) {
      setState(() {});
    }
  }

  void readStatusData() {
    try {
      context
          .read<StatusBloc>()
          .add(FetchStatusById(statusId: widget.statusId));
    } catch (error) {
      print('status detail screen  $error');
    }
  }

  void deleteStatus() {
    try {
      context
          .read<StatusBloc>()
          .add(FetchStatusById(statusId: widget.statusId));
    } catch (error) {
      print('status detail screen  $error');
    }
  }

  Future<void> fetchSeenUsers(List<String> seenUserIds) async {
    try {
      if (seenUserIds.isEmpty) {
        userList = [];
        setState(() {});
        return;
      }

      List<Map<String, dynamic>> fetchedUsers = [];

      for (var userId in seenUserIds) {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .get();

        if (doc.exists) {
          final data = doc.data();
          if (data != null) {
            fetchedUsers.add({
              'userName': data['name'],
              'profileImage': data['profile'],
            });
          }
        }
      }

      userList = fetchedUsers;
      setState(() {});
    } catch (e) {
      debugPrint('Error fetching seen users: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, true);
        return false; // Prevent default pop, since we already did it
      },
      child: Scaffold(
        body: BlocConsumer<StatusBloc, StatusState>(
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
            if (state is UserStatusSuccessMessage) {
              if (mounted) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const BottomNavBarScreen()));

                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Status successfully Deleted')),
                  );
                });
              }
            }
            if (state is UserStatusSuccessData) {
              getUserImage(state.data);
              return Column(
                children: [
                  Container(
                    color: Theme.of(context).colorScheme.onSecondary,
                    height: SizeUtils.screenHeight(context) * 0.13,
                    width: SizeUtils.screenWidth(context),
                    child: Padding(
                      padding:
                          const EdgeInsets.only(top: 32, bottom: 4, left: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 24, // You can adjust the size
                          backgroundImage: NetworkImage(userImage),
                          backgroundColor: Colors.transparent, // Optional
                        ),
                        title: ReusableText(
                          text: state.data.userName ?? 'No Name',
                          fontSize: 20,
                        ),
                        subtitle: ReusableText(
                          text:
                              'Today ${formatTimeFromTimestamp(state.data.createdAt)}',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  Stack(
                    children: [
                      SizedBox(
                        width: SizeUtils.screenWidth(context),
                        height: SizeUtils.screenHeight(context) * 0.77,
                        child: state.data.fileUrl != null
                            ? Image.network(
                                state.data.fileUrl!,
                                fit: BoxFit.cover,
                              )
                            : Center(
                                child: ReusableText(
                                text: state.data.caption ?? '',
                                fontSize: 24,
                              )),
                      ),
                      if (state.data.fileUrl != null &&
                          state.data.caption != '')
                        Positioned(
                          bottom: SizeUtils.screenHeight(context) * 0.02,
                          child: Container(
                            width: SizeUtils.screenWidth(context),
                            height: SizeUtils.screenHeight(context) * 0.1,
                            color: const Color.fromARGB(61, 111, 10, 243),
                            child: Center(
                              child: ReusableText(
                                text: state.data.caption ?? '',
                                textColor: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        )
                    ],
                  ),
                  Container(
                    // decoration: BoxDecoration(
                    //     // color: Theme.of(context).colorScheme.onSecondary,
                    //     borderRadius: const BorderRadius.only(
                    //         topLeft: Radius.circular(16),
                    //         topRight: Radius.circular(16))),
                    height: SizeUtils.screenHeight(context) * 0.1,
                    width: SizeUtils.screenWidth(context),
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                            context: context,
                            builder: (context) {
                              return SizedBox(
                                width: SizeUtils.screenWidth(context),
                                height: SizeUtils.screenHeight(context) * 0.3,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16, horizontal: 16),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height:
                                            SizeUtils.screenHeight(context) *
                                                0.3,
                                        width: SizeUtils.screenWidth(context) *
                                            0.8,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                                text: userList.isEmpty
                                                    ? 'No views'
                                                    : 'Seen by ${userList.length} people'),
                                            const Height(),
                                            Expanded(
                                              child: ListView.builder(
                                                itemCount: userList.length,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return ListTile(
                                                    leading: CircleAvatar(
                                                      backgroundImage: userList[
                                                                          index]
                                                                      [
                                                                      'profileImage'] !=
                                                                  null &&
                                                              userList[index][
                                                                      'profileImage']
                                                                  .toString()
                                                                  .isNotEmpty
                                                          ? NetworkImage(userList[
                                                                  index]
                                                              ['profileImage'])
                                                          : const AssetImage(
                                                                  'assets/images/bio_image.jpg')
                                                              as ImageProvider,
                                                    ),
                                                    title: ReusableText(
                                                        text: toTitleCase(
                                                            userList[index]
                                                                ['userName'])),
                                                  );
                                                },
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      GestureDetector(
                                          onTap: () {
                                            context.read<StatusBloc>().add(
                                                DeleteStatus(
                                                    statusId: widget.statusId));
                                            Navigator.of(context).pop();
                                          },
                                          child: const Icon(
                                            Icons.delete,
                                          ))
                                    ],
                                  ),
                                ),
                              );
                            });
                      },
                      child: const Icon(Icons.remove_red_eye),
                    ),
                  )
                ],
              );
            }
            return const Center(
              child: ReusableText(text: 'Data not fount'),
            );
          },
        ),
      ),
    );
  }
}
