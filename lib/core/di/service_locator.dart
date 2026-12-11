import 'package:dio/dio.dart';
import 'package:e_commerce/features/auth/data/data_sources/remote/auth_api_service.dart';
import 'package:e_commerce/features/auth/data/repo/auth_repo_ipml.dart';
import 'package:e_commerce/features/auth/domain/use_cases/check_auth_status_use_case.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_in/sign_in_cubit.dart';
import 'package:e_commerce/features/auth/presentation/manager/sign_up/sign_up_cubit.dart';
import 'package:e_commerce/features/layout/presentation/manager/navigation_cubit/navigation_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:e_commerce/core/cache/cache_helper.dart';
import 'package:e_commerce/core/cache/local_storage_interface.dart';
import 'package:e_commerce/core/cache/secure_storage_interface.dart';
import 'package:e_commerce/core/network/auth_interceptor.dart';
import 'package:e_commerce/core/network/dio_factory.dart';
import 'package:e_commerce/features/auth/domain/repo/auth_repo.dart';
import 'package:e_commerce/features/auth/domain/use_cases/sign_in_use_case.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  //! core
  final sharedPrefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  getIt.registerLazySingleton<CacheHelper>(
    () =>
        CacheHelper(getIt<SharedPreferences>(), getIt<FlutterSecureStorage>()),
  );

  getIt.registerLazySingleton<LocalStorage>(() => getIt<CacheHelper>());
  getIt.registerLazySingleton<SecureStorage>(() => getIt<CacheHelper>());

  // Netwoek
  getIt.registerLazySingleton<AuthInterceptor>(
    () => AuthInterceptor(getIt<SecureStorage>()),
  );

  getIt.registerLazySingleton<Dio>(
    () => DioFactory.initDio(getIt<AuthInterceptor>()),
  );

  //! Auth feature

  // Data Source
  getIt.registerLazySingleton<AuthApiService>(() => AuthApiService(getIt()));

  // Repository Implementation
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(getIt(), getIt(), getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton(() => SignInUseCase(getIt()));
  getIt.registerLazySingleton(() => SignUpUseCase(getIt()));
  getIt.registerLazySingleton(() => SignOutUseCase(getIt()));
  getIt.registerLazySingleton(() => CheckAuthStatusUseCase(getIt()));

  // Cubits

  getIt.registerFactory(() => SignInCubit(getIt()));
  getIt.registerFactory(() => SignUpCubit(getIt()));

  //! main layout feature

  getIt.registerFactory(() => NavigationCubit());

  // //! Categories feature

  // // Data Source
  // getIt.registerLazySingleton<CategoryApiService>(
  //   () => CategoryApiService(getIt<Dio>()),
  // );

  // // Repository Implementation
  // getIt.registerLazySingleton<CategoryRepo>(
  //   () => CategoryRepoImpl(getIt<CategoryApiService>()),
  // );

  // // Use Case
  // getIt.registerLazySingleton<GetCategoriesUseCase>(
  //   () => GetCategoriesUseCase(getIt<CategoryRepo>()),
  // );

  // // Cubit
  // getIt.registerFactory<CategoriesCubit>(
  //   () => CategoriesCubit(getIt<GetCategoriesUseCase>()),
  // );

  // //! user feature

  // //data source
  // getIt.registerLazySingleton<UserApiService>(
  //   () => UserApiService(getIt<Dio>()),
  // );

  // // Repository Implementation
  // getIt.registerLazySingleton<UserRepo>(
  //   () => UserRepoImpl(getIt<UserApiService>(), getIt<CacheHelper>()),
  // );
  // //use cases
  // getIt.registerLazySingleton<GetProfileUseCase>(
  //   () => GetProfileUseCase(getIt<UserRepo>()),
  // );
  // getIt.registerLazySingleton<GetCachedUserProfileUseCase>(
  //   () => GetCachedUserProfileUseCase(getIt<UserRepo>()),
  // );
  // //cubit
  // getIt.registerFactory(
  //   () => UserCubit(
  //     getIt<GetProfileUseCase>(),
  //     getIt<GetCachedUserProfileUseCase>(),
  //   ),
  // );

  // //! Products feature

  // // Data Source
  // getIt.registerLazySingleton<ProductsApiService>(
  //   () => ProductsApiService(getIt<Dio>()),
  // );
  // // Repository Implementation
  // getIt.registerLazySingleton<ProductsRepo>(
  //   () => ProductsRepoImpl(getIt<ProductsApiService>()),
  // );
  // // Use Cases
  // getIt.registerLazySingleton<GetProductsUseCase>(
  //   () => GetProductsUseCase(getIt<ProductsRepo>()),
  // );

  // getIt.registerLazySingleton<FilterProductsUseCase>(
  //   () => FilterProductsUseCase(getIt<ProductsRepo>()),
  // );
  // // Cubit
  // getIt.registerFactory<ProductsCubit>(
  //   () => ProductsCubit(
  //     getIt<GetProductsUseCase>(),
  //     getIt<FilterProductsUseCase>(),
  //   ),
  // );
  // //!modules
  // getIt.registerFactory<NavigationCubit>(() => NavigationCubit());
}
