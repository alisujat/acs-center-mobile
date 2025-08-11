import 'package:blog_app/core/common/widgets/loader.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:blog_app/core/utils/snackbar.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/auth/presentation/pages/signIn.dart';
import 'package:blog_app/core/common/widgets/elevated_button.dart';
import 'package:blog_app/core/common/widgets/spacer.dart';
import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/common/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 200, horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableText(
                text: 'Create Account',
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
                listener: (context, state) {
                  if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Something went wrong')));
                  } else if (state is AuthSuccess) {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const SignIn()));
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const Loader();
                  }
                  return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const Height(),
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
                                  context.read<AuthBloc>().add(AuthSignUp(
                                        email: emailController.text.trim(),
                                        name: nameController.text.trim(),
                                        password:
                                            passwordController.text.trim(),
                                      ));
                                }
                              },
                              label: 'Create Account',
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
                                            const SignIn()));
                              },
                              child:
                                  const Text('Already have an account? login'))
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
