import 'package:blog_app/core/theme/theme.dart';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:blog_app/dependency_injection.dart';
import 'package:blog_app/features/address/presentation/bloc/address_bloc.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/auth/splash/splash.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:blog_app/features/user_status/presentation/bloc/status_bloc.dart';
import 'package:blog_app/features/users/presentation/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  await SharedPrefs.init(); // MUST call before runApp()
  await dotenv.load(fileName: '.env');
  Stripe.publishableKey =
      'pk_test_51RtpGHQ5AxAvAXVSnrQFsrNgtfVlcxEjLgzpr9C9sX7OOTOn0pEtC6VG5F4g1u5nTmfKDvkwYmk5cYMec5B16pG500ng6iVac9';

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (context) => serviceLocator<AuthBloc>()),
      BlocProvider(create: (context) => serviceLocator<UserBloc>()),
      BlocProvider(create: (context) => serviceLocator<StatusBloc>()),
      BlocProvider(create: (context) => serviceLocator<ProductBloc>()),
      BlocProvider(create: (context) => serviceLocator<AddressBloc>())
      // BlocProvider(
      //   create: (context) => SubjectBloc(),
      // ),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Bloc Application',
        theme: AppTheme.darkTheme,
        home: const SplashScreen());
  }
}
