import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/networks/network_info.dart';
import 'core/observers/firebase_analytics_observer_info.dart';
import 'core/observers/firebase_crashlytics_core.dart';
import 'core/utils/bottom_sheet_info.dart';
import 'core/utils/date_picker_info.dart';
import 'core/utils/dialog_info.dart';
import 'core/utils/directory_info.dart';
import 'core/utils/image_compress_info.dart';
import 'core/utils/local_picker_info.dart';
import 'core/utils/toast_info.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/datasources/config_local_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/data/repositories/config_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/repositories/config_repository.dart';
import 'features/auth/domain/usecases/check_sign_in_status_use_case.dart';
import 'features/auth/domain/usecases/get_yaml_usecase.dart';
import 'features/auth/domain/usecases/reset_password_usecase.dart';
import 'features/auth/domain/usecases/send_email_verification_usecase.dart';
import 'features/auth/domain/usecases/sign_in_use_case.dart';
import 'features/auth/domain/usecases/sign_out_use_case.dart';
import 'features/auth/domain/usecases/sign_up_usecase.dart';
import 'features/auth/presentation/cubit/onboarding/onboarding_cubit.dart';
import 'features/auth/presentation/cubit/yaml/yaml_cubit.dart';
import 'features/home/presentation/cubit/my_products_filter/my_products_filter_cubit.dart';
import 'features/locale/data/datasources/locale_local_datasource.dart';
import 'features/locale/data/repositories/locale_repository_impl.dart';
import 'features/locale/domain/repositories/locale_repository.dart';
import 'features/locale/domain/usecases/get_locale_usecase.dart';
import 'features/locale/domain/usecases/set_locale_usecase.dart';
import 'features/locale/presentation/cubit/locale/locale_cubit.dart';
import 'features/main/presentation/cubit/bottom_navigation/bottom_navigation_cubit.dart';
import 'features/product/data/datasources/category_remote_datasource.dart';
import 'features/product/data/datasources/location_remote_datasource.dart';
import 'features/product/data/datasources/product_remote_datasource.dart';
import 'features/product/data/repositories/category_repository_impl.dart';
import 'features/product/data/repositories/location_repository_impl.dart';
import 'features/product/data/repositories/product_repository_impl.dart';
import 'features/product/domain/repositories/category_repository.dart';
import 'features/product/domain/repositories/location_repository.dart';
import 'features/product/domain/repositories/product_repository.dart';
import 'features/product/domain/usecases/add_location_usecase.dart';
import 'features/product/domain/usecases/add_product_usecase.dart';
import 'features/product/domain/usecases/delete_my_product_usecase.dart';
import 'features/product/domain/usecases/edit_location_usecase.dart';
import 'features/product/domain/usecases/get_categories_usecase.dart';
import 'features/product/domain/usecases/get_global_products_usecase.dart';
import 'features/product/domain/usecases/get_locations_usecase.dart';
import 'features/product/domain/usecases/get_my_products_usecase.dart';
import 'features/product/domain/usecases/get_submitted_new_product_usecase.dart';
import 'features/product/domain/usecases/submit_new_product_usecase.dart';
import 'features/product/domain/usecases/update_my_product_quantity_usecase.dart';
import 'features/product/presentation/cubit/add_product/add_product_cubit.dart';
import 'features/product/presentation/cubit/add_product_location/add_product_location_cubit.dart';
import 'features/product/presentation/cubit/checking_product/checking_product_cubit.dart';
import 'features/product/presentation/cubit/edit_product_location/edit_product_location_cubit.dart';
import 'features/product/presentation/cubit/my_products/my_products_cubit.dart';
import 'features/product/presentation/cubit/product_category/product_category_cubit.dart';
import 'features/product/presentation/cubit/product_locations/product_locations_cubit.dart';
import 'features/product/presentation/cubit/submitted_new_products/submitted_new_products_cubit.dart';
import 'features/search_products/presentation/cubit/search_products/search_products_cubit.dart';
import 'features/search_products/presentation/cubit/search_products_filter/search_products_filter_cubit.dart';
import 'features/setting/data/datasources/user_remote_datasource.dart';
import 'features/setting/data/repositories/user_repository_impl.dart';
import 'features/setting/domain/repositories/user_repository.dart';
import 'features/setting/domain/usecases/get_profile_usecase.dart';
import 'features/setting/presentation/cubit/profile/profile_cubit.dart';
import 'shared/widgets/loadings/cubit/full_screen_loading/full_screen_loading_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _extnernal();

  await _core();

  await _shared();

  await _locale();

  await _auth();

  await _main();

  await _product();

  await _searchProducts();

  await _setting();
}

Future<void> _extnernal() async {
  // Connectivity
  sl.registerLazySingleton<Connectivity>(() {
    return Connectivity();
  });

  // Firebase Analytics
  sl.registerLazySingleton<FirebaseAnalytics>(() {
    return FirebaseAnalytics.instance;
  });

  // Firebase Firestore
  sl.registerLazySingleton<FirebaseFirestore>(() {
    return FirebaseFirestore.instance;
  });

  // Firebase Auth
  sl.registerLazySingleton<FirebaseAuth>(() {
    return FirebaseAuth.instance;
  });

  // shared preferences
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() {
    return sharedPreferences;
  });

  // Firebase Storage
  sl.registerLazySingleton<FirebaseStorage>(() {
    return FirebaseStorage.instance;
  });

  // Image Picker
  sl.registerLazySingleton<ImagePicker>(() {
    return ImagePicker();
  });
}

Future<void> _core() async {
  // bottom sheet
  sl.registerLazySingleton<BottomSheetInfo>(() {
    return BottomSheetInfoImpl();
  });

  // dialog info
  sl.registerLazySingleton<DialogInfo>(() {
    return DialogInfoImpl();
  });

  // toast info
  sl.registerLazySingleton<ToastInfo>(() {
    return ToastInfoImpl();
  });

  // date picker info
  sl.registerLazySingleton<DatePickerInfo>(() {
    return DatePickerInfoImpl();
  });

  // network info
  sl.registerLazySingleton<NetworkInfo>(() {
    return NetworkInfoImpl(
      connectivity: sl(),
    );
  });

  // FirebaseAnalyticsObserverInfo
  sl.registerLazySingleton<FirebaseAnalyticsObserverInfo>(
    () => FirebaseAnalyticsObserverInfoImpl(
      analytics: sl(),
    ),
  );

  sl.registerLazySingleton<FirebaseCrashlyticsCore>(() {
    return FirebaseCrashlyticsCoreImpl();
  });

  // image picker info
  sl.registerLazySingleton<LocalPickerInfo>(() {
    return LocalPickerInfoImpl(
      imagePicker: sl(),
    );
  });

  // directory info
  sl.registerLazySingleton<DirectoryInfo>(() {
    return const DirectoryInfoImpl();
  });

  // image compress info
  sl.registerLazySingleton<ImageCompressInfo>(() {
    return ImageCompressInfoImpl(
      directoryInfo: sl<DirectoryInfo>(),
    );
  });
}

Future<void> _shared() async {
  // full screen loading cubit
  sl.registerFactory<FullScreenLoadingCubit>(() {
    return FullScreenLoadingCubit();
  });
}

Future<void> _locale() async {
  // datasources
  sl.registerLazySingleton<LocaleLocalDataSource>(() {
    return LocaleLocalDataSourceImpl(
      sharedPreferences: sl(),
    );
  });

  // repositories
  sl.registerLazySingleton<LocaleRepository>(() {
    return LocaleRepositoryImpl(
      localeLocalDataSource: sl(),
    );
  });

  // usecases
  sl.registerLazySingleton<GetLocaleUseCase>(() {
    return GetLocaleUseCase(
      localeRepository: sl(),
    );
  });
  sl.registerLazySingleton<SetLocaleUseCase>(() {
    return SetLocaleUseCase(
      localeRepository: sl(),
    );
  });

  // cubit
  sl.registerFactory<LocaleCubit>(() {
    return LocaleCubit(
      getLocaleUseCase: sl(),
      setLocaleUseCase: sl(),
    );
  });
}

Future<void> _auth() async {
  // data source
  sl.registerLazySingleton<AuthRemoteDataSource>(() {
    return AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firebaseFirestore: sl(),
    );
  });
  sl.registerLazySingleton<ConfigLocalDataSource>(() {
    return ConfigLocalDataSourceImpl();
  });

  // repository
  sl.registerLazySingleton<AuthRepository>(() {
    return AuthRepositoryImpl(
      networkInfo: sl(),
      authRemoteDataSource: sl(),
    );
  });
  sl.registerLazySingleton<ConfigRepository>(() {
    return ConfigRepositoryImpl(
      configLocalDataSource: sl(),
    );
  });

  // use case
  sl.registerLazySingleton<CheckSignInStatusUseCase>(() {
    return CheckSignInStatusUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SignUpUseCase>(() {
    return SignUpUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SendEmailVerificationUseCase>(() {
    return SendEmailVerificationUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SignInUseCase>(() {
    return SignInUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<ResetPasswordUseCase>(() {
    return ResetPasswordUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<SignOutUseCase>(() {
    return SignOutUseCase(
      authRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetYamlUseCase>(() {
    return GetYamlUseCase(
      configRepository: sl(),
    );
  });

  // cubit
  sl.registerFactory<YamlCubit>(() {
    return YamlCubit(
      getYamlUseCase: sl(),
    );
  });
  sl.registerFactory<OnboardingCubit>(() {
    return OnboardingCubit();
  });
}

Future<void> _main() async {
  // cubit
  sl.registerFactory<BottomNavigationCubit>(() {
    return BottomNavigationCubit();
  });
}

Future<void> _product() async {
  // data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(() {
    return ProductRemoteDataSourceImpl(
      firebaseFirestore: sl(),
      firebaseAuth: sl(),
      firebaseStorage: sl(),
      imageCompressInfo: sl(),
    );
  });
  sl.registerLazySingleton<CategoryRemoteDataSource>(() {
    return CategoryRemoteDataSourceImpl(
      firebaseFirestore: sl(),
    );
  });
  sl.registerLazySingleton<LocationRemoteDataSource>(() {
    return LocationRemoteDataSourceImpl(
      firebaseFirestore: sl(),
      firebaseAuth: sl(),
    );
  });

  // repositories
  sl.registerLazySingleton<ProductRepository>(() {
    return ProductRepositoryImpl(
      networkInfo: sl(),
      productRemoteDataSource: sl(),
    );
  });
  sl.registerLazySingleton<CategoryRepository>(() {
    return CategoryRepositoryImpl(
      networkInfo: sl(),
      categoryRemoteDataSource: sl(),
    );
  });
  sl.registerLazySingleton<LocationRepository>(() {
    return LocationRepositoryImpl(
      networkInfo: sl(),
      locationRemoteDataSource: sl(),
    );
  });

  // use cases
  sl.registerLazySingleton<GetMyProductsUseCase>(() {
    return GetMyProductsUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<UpdateMyProductQuantityUseCase>(() {
    return UpdateMyProductQuantityUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<DeleteMyProductUseCase>(() {
    return DeleteMyProductUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetGlobalProductsUseCase>(() {
    return GetGlobalProductsUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<AddProductUseCase>(() {
    return AddProductUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<SubmitNewProductUseCase>(() {
    return SubmitNewProductUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetSubmittedNewProductsUseCase>(() {
    return GetSubmittedNewProductsUseCase(
      productRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetCategoriesUseCase>(() {
    return GetCategoriesUseCase(
      categoryRepository: sl(),
    );
  });
  sl.registerLazySingleton<GetLocationsUseCase>(() {
    return GetLocationsUseCase(
      locationRepository: sl(),
    );
  });
  sl.registerLazySingleton<AddLocationUseCase>(() {
    return AddLocationUseCase(
      locationRepository: sl(),
    );
  });
  sl.registerLazySingleton<EditLocationUseCase>(() {
    return EditLocationUseCase(
      locationRepository: sl(),
    );
  });

  // cubit
  sl.registerFactory<CheckingProductCubit>(() {
    return CheckingProductCubit(
      getMyProductsUseCase: sl(),
      getGlobalProductsUseCase: sl(),
    );
  });
  sl.registerFactory<AddProductCubit>(() {
    return AddProductCubit(
      addProductUseCase: sl(),
      submitNewProductUseCase: sl(),
    );
  });
  sl.registerFactory<ProductCategoryCubit>(() {
    return ProductCategoryCubit(
      getCategoriesUseCase: sl(),
    );
  });
  sl.registerFactory<ProductLocationsCubit>(() {
    return ProductLocationsCubit(
      getLocationsUseCase: sl(),
    );
  });
  sl.registerFactory<AddProductLocationCubit>(() {
    return AddProductLocationCubit(
      addLocationUseCase: sl(),
    );
  });
  sl.registerFactory<EditProductLocationCubit>(() {
    return EditProductLocationCubit(
      editLocationUseCase: sl(),
    );
  });
  sl.registerFactory<SubmittedNewProductsCubit>(() {
    return SubmittedNewProductsCubit(
      getSubmittedNewProductsUseCase: sl(),
    );
  });
  sl.registerFactory<MyProductsCubit>(() {
    return MyProductsCubit(
      getMyProductsUseCase: sl(),
      updateMyProductQuantityUseCase: sl(),
      deleteMyProductUseCase: sl(),
    );
  });
  sl.registerFactory<MyProductsFilterCubit>(() {
    return MyProductsFilterCubit();
  });
}

Future<void> _searchProducts() async {
  // cubit
  sl.registerFactory<SearchProductsFilterCubit>(() {
    return SearchProductsFilterCubit();
  });
  sl.registerFactory<SearchProductsCubit>(() {
    return SearchProductsCubit(
      deleteMyProductUseCase: sl(),
      getMyProductsUseCase: sl(),
      updateMyProductQuantityUseCase: sl(),
    );
  });
}

Future<void> _setting() async {
  // data sources
  sl.registerLazySingleton<UserRemoteDataSource>(() {
    return UserRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firebaseFirestore: sl(),
    );
  });

  // repositories
  sl.registerLazySingleton<UserRepository>(() {
    return UserRepositoryImpl(
      networkInfo: sl(),
      userRemoteDataSource: sl(),
    );
  });

  // use cases
  sl.registerLazySingleton<GetProfileUseCase>(() {
    return GetProfileUseCase(
      userRepository: sl(),
    );
  });

  // cubit
  sl.registerFactory<ProfileCubit>(() {
    return ProfileCubit(
      getProfileUseCase: sl(),
    );
  });
}
