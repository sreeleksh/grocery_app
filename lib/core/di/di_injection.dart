import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/product_local_datasource.dart';
import '../../data/repositories/auth_repo_impl.dart';
import '../../domain/repository/auth_repo.dart';
import '../../domain/repository/product_repo.dart';
import '../../domain/usescases/check_login_status.dart';
import '../../domain/usescases/productUsecase.dart';
import '../../domain/usescases/login_usecase.dart';
import '../../domain/usescases/signup.dart';
import '../../presentation/auth/bloc/auth_bloc.dart';
import '../../presentation/product/bloc/product_bloc.dart';
import '../../data/repositories/product_repo_imp.dart';
import '../../presentation/auth/bloc/auth_bloc.dart';
import '../../presentation/product/bloc/product_bloc.dart';
import '../../data/datasources/cart_local_datasources.dart';
import '../../presentation/cart/bloc/cart_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Shared Preferences
  sl.registerSingleton<SharedPreferencesAsync>(
    SharedPreferencesAsync(),
  );

  // Data Sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(
      sl<SharedPreferencesAsync>(),
    ),
  );

  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSource(),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      sl<ProductLocalDataSource>(),
    ),
  );

  // UseCases
  sl.registerLazySingleton<Signup>(
    () => Signup(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<Login>(
    () => Login(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<CheckLoginStatus>(
    () => CheckLoginStatus(
      sl<AuthRepository>(),
    ),
  );

  sl.registerLazySingleton<GetProducts>(
    () => GetProducts(
      sl<ProductRepository>(),
    ),
  );

  // BLoCs
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      signup: sl<Signup>(),
      login: sl<Login>(),
      checkLoginStatus: sl<CheckLoginStatus>(),
    ),
  );

  sl.registerFactory<ProductBloc>(
    () => ProductBloc(
      getProducts: sl<GetProducts>(),
    ),
  );
  sl.registerFactory<CartBloc>(
    () => CartBloc(
      localDataSource: sl<CartLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSource(
      sl<SharedPreferencesAsync>(),
    ),
  );
}
