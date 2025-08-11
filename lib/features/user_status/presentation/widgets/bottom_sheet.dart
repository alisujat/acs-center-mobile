import 'dart:io';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/picker.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/features/user_status/data/model/status.dart';
import 'package:blog_app/features/user_status/presentation/bloc/status_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

Future<dynamic> showUploadOptionBottomSheet(BuildContext context) async {
  String? pickedFile;
  TextEditingController _textController = TextEditingController();
  final uuid = Uuid();

  void addStatus() async {
    final enteredText = _textController.text.trim();
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(SharedPrefs.getUserId())
        .get();

    final userName = userDoc.data()?['name'] ?? '';

    if (pickedFile == null && enteredText.isEmpty) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add an image or text')),
      );
      return;
    }

    // ✅ Dispatch event to Bloc
    context.read<StatusBloc>().add(
          AddStatusEvent(
            userUploadModel: UserUploadModel(
                statusId: uuid.v4(),
                userId: SharedPrefs.getUserId() ?? '',
                fileUrl: pickedFile,
                caption: enteredText,
                createdAt: Timestamp.now(),
                userName: userName),
          ),
        );
    context.read<StatusBloc>().add(FetchStatusList());

    // ✅ You can optionally pop here if the Bloc succeeds
    // Navigator.of(context).pop();
  }

  return showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setModalState) {
          return BlocConsumer<StatusBloc, StatusState>(
            listener: (context, state) {
              if (state is UserStatusFailure) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to upload status')));
              }
              if (state is UserStatusSuccessMessage) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Status Uploaded Successfully')));
              }
            },
            builder: (context, state) {
              if (state is UserStatusLoading) {
                return const Loader();
              }
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 16,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Container(
                          height: 5,
                          width: 50,
                          color: Colors.grey[300],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ListTile(
                              leading: const Icon(Icons.image),
                              title: pickedFile != null
                                  ? const Text('Change Image')
                                  : const Text("Upload Image"),
                              onTap: () async {
                                final file = await uploadImage();
                                if (file != '') {
                                  setModalState(() {
                                    pickedFile = file;
                                  });
                                }
                              },
                            ),
                          ),
                          if (pickedFile != null)
                            SizedBox(
                              height: SizeUtils.screenHeight(context) * 0.15,
                              width: SizeUtils.screenWidth(context) * 0.25,
                              child: Image.network(pickedFile!),
                            )
                        ],
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: TextField(
                          controller: _textController,
                          decoration: const InputDecoration(
                              hintText: "Enter Description"),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: addStatus,
                        child: const Text("Upload"),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    },
  );
}
