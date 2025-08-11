import 'dart:io';
import 'package:blog_app/core/common/widgets/app_bar.dart';
import 'package:blog_app/core/common/widgets/bottom_navbar.dart';
import 'package:blog_app/core/common/widgets/elevated_button.dart';
import 'package:blog_app/core/common/widgets/image_picker.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/textfield.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/cloudinary_file.dart';
import 'package:blog_app/features/auth/presentation/pages/signup.dart';
import 'package:blog_app/features/users/presentation/bloc/user_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserEdit extends StatefulWidget {
  const UserEdit({super.key});

  @override
  State<UserEdit> createState() => _UserEditState();
}

class _UserEditState extends State<UserEdit> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phone = TextEditingController();
  String profile = '';
  final about = TextEditingController();
  File? _profileImage;

  @override
  void dispose() {
    nameController.clear();
    emailController.clear();
    phone.clear();
    profile = '';
    about.clear();
    super.dispose();
  }

  @override
  void initState() {
    _getData();

    super.initState();
  }

  void _getData() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    final userDoc =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();
    nameController.text = userDoc.data()?['name'] ?? "";
    emailController.text = userDoc.data()?['email'] ?? "";
    phone.text = userDoc.data()?['phone'] ?? "";
    about.text = userDoc.data()?['about'] ?? "";
    profile = userDoc.data()?['profile'];
    // setState(() {});
  }

  void _editUser() {
    if (_formKey.currentState!.validate()) {
      final userBloc = context.read<UserBloc>();

      final user = CreateUser(
        name: nameController.text,
        email: emailController.text,
        phone: phone.text,
        profile: profile,
        about: about.text,
        isActive: true,
        role: 'user',
      );
      userBloc.add(user);
    }
  }

  Future<void> _selectImage() async {
    final imagePath = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => CircularImagePicker(
                imageUrl: profile,
              )),
    );

    if (imagePath != null && imagePath is String) {
      // setState(() async {
      _profileImage = File(imagePath);
      final imageUrl = await uploadImageToCloudinary(_profileImage!);
      profile = imageUrl ?? '';
      setState(() {});
      // });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'Hi, Sujat!'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Height(
                height: 32,
              ),
              // Avatar with image
              GestureDetector(
                onTap: _selectImage,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _profileImage != null ? Colors.blue : Colors.grey,
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : profile != ''
                            ? NetworkImage(profile) as ImageProvider
                            : const AssetImage('assets/images/bio_image.jpg')
                                as ImageProvider,
                    child: _profileImage == null && profile == ''
                        ? const Icon(Icons.add_a_photo, size: 30)
                        : null,
                  ),
                ),
              ),
              BlocConsumer<UserBloc, UserState>(
                listener: (context, state) {
                  if (state is UserFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Something went wrong')));
                  } else if (state is UserSuccess) {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const BottomNavBarScreen()));
                  }
                },
                builder: (context, state) {
                  if (state is UserLoading) {
                    return const Loader();
                  }
                  return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const Height(),
                          CommonTextField(
                            label: 'Full Name',
                            controller: nameController,
                          ),
                          const Height(),
                          CommonTextField(
                            label: 'Email',
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const Height(),
                          CommonTextField(
                            label: 'Phone',
                            controller: phone,
                            keyboardType: TextInputType.number,
                          ),
                          const Height(),
                          CommonTextField(
                            label: 'About',
                            controller: about,
                          ),
                          const Height(
                            height: 32,
                          ),
                          SizedBox(
                            width: SizeUtils.screenWidth(context),
                            child: CommonButton(
                              onPressed: _editUser,
                              label: 'Update Profile',
                              color: Theme.of(context).colorScheme.onSecondary,
                            ),
                          ),
                          const Height(),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (
                                      context,
                                    ) =>
                                            const Signup()));
                              },
                              child: const Text(
                                'Delete Account',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 16),
                              ))
                        ],
                      ));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
