import 'package:blog_app/core/secrets/app_secret.dart';
import 'package:blog_app/features/address/data/remote_data_source.dart/address_remote_source.dart';
import 'package:blog_app/features/address/data/repository_impl.dart/address_repo_impl.dart';
import 'package:blog_app/features/address/domain/repository/repository.dart';
import 'package:blog_app/features/address/domain/use_case/add_address.dart';
import 'package:blog_app/features/address/domain/use_case/read_all_address.dart';
import 'package:blog_app/features/address/presentation/bloc/address_bloc.dart';
import 'package:blog_app/features/auth/data/data_source/auth_remote_datasource.dart';
import 'package:blog_app/features/auth/data/repositories_impl/auth_repo_impl.dart';
import 'package:blog_app/features/auth/domain/repositories/auth_repositories.dart';
import 'package:blog_app/features/auth/domain/use_cases/sign_in_email.dart';
import 'package:blog_app/features/auth/domain/use_cases/sign_out.dart';
import 'package:blog_app/features/auth/domain/use_cases/sign_up.dart';
import 'package:blog_app/features/auth/domain/use_cases/sing_in.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/product/data/product_remote_data_source.dart/product_data_source.dart';
import 'package:blog_app/features/product/data/repositories_implementation/product_repositories_impl.dart';
import 'package:blog_app/features/product/domain/repositories/product_repositories.dart';
import 'package:blog_app/features/product/domain/usecases/add_product.dart';
import 'package:blog_app/features/product/domain/usecases/delete_product.dart';
import 'package:blog_app/features/product/domain/usecases/fetch_all_product.dart';
import 'package:blog_app/features/product/domain/usecases/fetch_by_id.dart';
import 'package:blog_app/features/product/domain/usecases/update_product.dart';
import 'package:blog_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:blog_app/features/user_status/data/remote_data_source/remote_data_source.dart';
import 'package:blog_app/features/user_status/data/repositores_imp/user_status_repo_impl.dart';
import 'package:blog_app/features/user_status/domain/repositories/user_status_repositories.dart';
import 'package:blog_app/features/user_status/domain/usecases/add_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/delete_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/fetch_status.dart';
import 'package:blog_app/features/user_status/domain/usecases/fetch_status_by_id.dart';
import 'package:blog_app/features/user_status/domain/usecases/update_status.dart';
import 'package:blog_app/features/user_status/presentation/bloc/status_bloc.dart';
import 'package:blog_app/features/users/data/data_source/users_remote_data_source.dart';
import 'package:blog_app/features/users/data/repositories_impl/users_repo_imp.dart';
import 'package:blog_app/features/users/domain/repositories/user_repositories.dart';
import 'package:blog_app/features/users/domain/usecases/create_user.dart';
import 'package:blog_app/features/users/presentation/bloc/user_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';

final serviceLocator = GetIt.instance;
Future<void> initDependencies() async {
  _initAuth();
  final firebase = await Firebase.initializeApp();
  serviceLocator.registerLazySingleton(() => firebase);
  serviceLocator
      .registerLazySingleton(() => FirebaseAuth.instance); // ✅ Add this
  serviceLocator
      .registerLazySingleton(() => FirebaseFirestore.instance); // ✅ Add this
}

void _initAuth() {
  // Auth Service Locator
  serviceLocator.registerFactory<AuthRemoteDatasource>(
      () => AuthRemoteDatasourceImpl(serviceLocator()));

  serviceLocator
      .registerFactory<AuthRepositories>(() => AuthRepoImpl(serviceLocator()));

  serviceLocator
      .registerFactory<UserSignUp>(() => UserSignUp(serviceLocator()));

  serviceLocator
      .registerFactory<UserSignIn>(() => UserSignIn(serviceLocator()));

  serviceLocator.registerFactory<UserSignInWithGoogle>(
      () => UserSignInWithGoogle(serviceLocator()));

  serviceLocator
      .registerFactory<UserSignOut>(() => UserSignOut(serviceLocator()));

// User Service Locator
  serviceLocator.registerFactory<UsersRemoteDataSource>(
      () => UsersRemoteDataSourceImpl(serviceLocator(), serviceLocator()));

  serviceLocator.registerFactory<UserRepositories>(
      () => UserRepositoriesImpl(serviceLocator()));

  serviceLocator.registerFactory<CreateUserUseCase>(
      () => CreateUserUseCase(serviceLocator()));

  // User Status Locator
  serviceLocator.registerFactory<UserStatusRemoteDataSource>(
      () => UserStatusRemoteDataSourceImpl(serviceLocator(), serviceLocator()));

  serviceLocator.registerFactory<UserStatusRepositories>(
      () => UserStatusRepoImpl(serviceLocator()));

  serviceLocator.registerFactory<AddStatus>(() => AddStatus(serviceLocator()));
  serviceLocator
      .registerFactory<FetchAllStatus>(() => FetchAllStatus(serviceLocator()));

  serviceLocator.registerFactory<FetchStatusByIdUserCase>(
      () => FetchStatusByIdUserCase(serviceLocator()));

  serviceLocator.registerFactory<DeleteStatusUseCase>(
      () => DeleteStatusUseCase(serviceLocator()));

  serviceLocator.registerFactory<UpdateStatusUserCase>(
      () => UpdateStatusUserCase(serviceLocator()));

  // Product Locator
  serviceLocator.registerFactory<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(serviceLocator(), serviceLocator()));

  serviceLocator.registerFactory<ProductRepositories>(
      () => ProductRepoImpl(serviceLocator()));

  serviceLocator.registerFactory<AddProductUseCase>(
      () => AddProductUseCase(serviceLocator()));
  serviceLocator.registerFactory<FetchAllProductUseCase>(
      () => FetchAllProductUseCase(serviceLocator()));

  serviceLocator.registerFactory<FetchProductByIdUseCase>(
      () => FetchProductByIdUseCase(serviceLocator()));

  serviceLocator.registerFactory<DeleteProductUseCase>(
      () => DeleteProductUseCase(serviceLocator()));

  serviceLocator.registerFactory<UpdateProductUserCase>(
      () => UpdateProductUserCase(serviceLocator()));

  // add address dependency
  serviceLocator.registerFactory<AddressRemoteSource>(() =>
      AddressRemoteDataSourceImpl(
          firebaseAuth: serviceLocator(), firebaseFirestore: serviceLocator()));
  serviceLocator.registerFactory<AddressRepository>(
      () => AddressRepoImpl(serviceLocator()));

    serviceLocator.registerFactory<AddAddressUseCase>(
      () => AddAddressUseCase(serviceLocator()));

      serviceLocator.registerFactory<ReadAllAddressUseCase>(
      () => ReadAllAddressUseCase(serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => UserBloc(createUser: serviceLocator()));

  serviceLocator.registerLazySingleton(() => AuthBloc(
      userSignUp: serviceLocator(),
      userSignIn: serviceLocator(),
      google: serviceLocator(),
      signOut: serviceLocator()));

  serviceLocator.registerLazySingleton(() => StatusBloc(
      addStatusEvent: serviceLocator(),
      fetchStatusList: serviceLocator(),
      fetchStatusById: serviceLocator(),
      deleteStatusUseCase: serviceLocator(),
      updateStatusUserCase: serviceLocator()));

  serviceLocator.registerLazySingleton(() => ProductBloc(
      addProduct: serviceLocator(),
      fetchAllProduct: serviceLocator(),
      fetchProductById: serviceLocator(),
      deleteProduct: serviceLocator(),
      updateProduct: serviceLocator()));

  serviceLocator.registerLazySingleton(() => AddressBloc(serviceLocator(), serviceLocator()));
}
