import 'package:blog_app/core/common/widgets/bottom_navbar.dart';
import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/core/utils/snackbar.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/home/presentation/pages/home.dart';
import 'package:blog_app/features/auth/presentation/pages/signup.dart';
import 'package:blog_app/core/common/widgets/elevated_button.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/common/widgets/textfield.dart';
import 'package:blog_app/features/users/presentation/pages/edit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final loginCount = 0;

  @override
  void dispose() {
    emailController.clear();
    passwordController.clear();
    super.dispose();
  }

  Future<int?> getLoginCount() async {
    final user = FirebaseAuth.instance.currentUser;
    final userId = user?.uid;
    final userToken = await user?.getIdToken();
    if (userId == null) throw 'User Deosnt Exist';
    SharedPrefs.setUserId(userId);
    SharedPrefs.setFirebaseToken(userToken ?? '');

    try {
      final userRef =
          FirebaseFirestore.instance.collection('users').doc(userId);
      final userDoc = await userRef.get();

      if (userDoc.exists) {
        // Get the value of the 'loginCount' field
        final loginCount = userDoc.data()?['loginCount'];
        final name = userDoc.data()?['name'];
        final email = userDoc.data()?['email'];
        SharedPrefs.setUserName(name);
        SharedPrefs.setUserEmail(email);

        // Atomically increment loginCount by 1
        await userRef.set(
          {
            'loginCount': FieldValue.increment(1),
            'lastLoginAt':
                FieldValue.serverTimestamp(), // optional: track last login
          },
          SetOptions(merge: true),
        );
        return loginCount;
      } else {
        await userRef.set(
          {
            'loginCount': FieldValue.increment(1),
            'lastLoginAt':
                FieldValue.serverTimestamp(), // optional: track last login
          },
          SetOptions(merge: true),
        );
        return 0;
      }
    } catch (e) {
      print('Error fetching login count: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: SizeUtils.screenHeight(context) * 0.18, horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableText(
                text: 'Please Login',
                textColor: Theme.of(context).highlightColor,
                fontSize: 40,
              ),
              const Height(),
              const ReusableText(
                text: 'ACS Center',
                fontSize: 28,
              ),
              const Height(
                height: 32,
              ),
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) async {
                  if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  } else if (state is AuthSuccess) {
                    final count = await getLoginCount();
                    await SharedPrefs.setIsLoggedIn(true);

                    if (!mounted) return;
                    if (count == 0) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (context) => const UserEdit()),
                      );
                    } else {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (context) => const BottomNavBarScreen()),
                      );
                    }
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const Center(child: Loader());
                  }
                  return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CommonTextField(
                            label: 'Email',
                            controller: emailController,
                          ),
                          const Height(),
                          CommonTextField(
                            label: 'Passsword',
                            controller: passwordController,
                            obscureText: true,
                          ),
                          const Height(
                            height: 32,
                          ),
                          SizedBox(
                            width: SizeUtils.screenWidth(context),
                            child: CommonButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(AuthSignIn(
                                      email: emailController.text,
                                      password: passwordController.text));
                                }
                              },
                              label: 'Sign In',
                              color: Theme.of(context).colorScheme.onSecondary,
                            ),
                          ),
                          const Height(),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  thickness: 1, // Change thickness as needed
                                  endIndent: 8,
                                ),
                              ),
                              const Text('Or'),
                              Expanded(
                                child: Divider(
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  thickness: 1,
                                  indent: 8,
                                ),
                              ),
                            ],
                          ),
                          const Height(),
                          SizedBox(
                            width: SizeUtils.screenWidth(context),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // your action here
                                context
                                    .read<AuthBloc>()
                                    .add(AuthSignInGoogle());
                              },
                              icon: const Icon(Icons.login, size: 20),
                              label: const Text('Google'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                textStyle: const TextStyle(fontSize: 16),
                              ),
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
                              child:
                                  const Text("Don't have an account? Register"))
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
