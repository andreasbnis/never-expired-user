import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expiring_products_user/core/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/observers/bloc_observer_info.dart';
import 'core/observers/firebase_crashlytics_core.dart';
import 'core/routers/router_info.dart';
import 'features/ads/presentation/cubit/ads/ads_cubit.dart';
import 'features/auth/presentation/cubit/yaml/yaml_cubit.dart';
import 'features/home/presentation/cubit/my_products_filter/my_products_filter_cubit.dart';
import 'features/locale/presentation/cubit/locale/locale_cubit.dart';
import 'features/main/presentation/cubit/bottom_navigation/bottom_navigation_cubit.dart';
import 'features/notification/presentation/cubit/notifications/notifications_cubit.dart';
import 'features/product/presentation/cubit/my_products/my_products_cubit.dart';
import 'features/product/presentation/cubit/product_category/product_category_cubit.dart';
import 'features/product/presentation/cubit/product_locations/product_locations_cubit.dart';
import 'features/product/presentation/cubit/submitted_new_products/submitted_new_products_cubit.dart';
import 'features/setting/presentation/cubit/profile/profile_cubit.dart';
import 'service_locator.dart' as di;
import 'service_locator.dart';
import 'shared/configs/theme_config.dart';
import 'shared/extensions/locale_parsing.dart';
import 'shared/widgets/loadings/cubit/full_screen_loading/full_screen_loading_cubit.dart';
import 'shared/widgets/loadings/full_screen_loading_widget.dart';

Future<void> main() async {
  // Initialize app
  await init();

  runApp(const MainApp());
}

Future<void> init() async {
  WidgetsFlutterBinding.ensureInitialized();

  // bloc observer
  Bloc.observer = BlocObserverInfo();

  // set orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // firebase init
  await Firebase.initializeApp();

  // Initialize dependency injection
  await di.init();

  if (!kDebugMode) {
    // init firebase crashlytics: gagal pun aplikasi tetap dibuka
    try {
      await sl<FirebaseCrashlyticsCore>().init();
    } catch (_) {}
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di.sl<FullScreenLoadingCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<YamlCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<LocaleCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<BottomNavigationCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<ProductCategoryCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<ProductLocationsCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<MyProductsFilterCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<MyProductsCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<SubmittedNewProductsCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<ProfileCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<AdsCubit>(),
        ),
        BlocProvider(
          create: (context) => di.sl<NotificationsCubit>(),
        ),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routeInformationParser: RouterInfo.router.routeInformationParser,
            routerDelegate: RouterInfo.router.routerDelegate,
            routeInformationProvider:
                RouterInfo.router.routeInformationProvider,
            theme: ThemeConfig.light,
            supportedLocales: SupportLocale.values.map((e) {
              return e.locale;
            }).toList(),
            locale: state.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            builder: (context, child) {
              return Stack(
                children: [
                  child!,
                  BlocBuilder<FullScreenLoadingCubit, FullScreenLoadingState>(
                    builder: (context, state) {
                      if (state is ShowFullScreenLoading) {
                        return FullScreenLoadingWidget(
                          message: state.message,
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}
