import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/observers/logger.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/widgets/logo/app_logo_widget.dart';
import '../../../locale/presentation/cubit/locale/locale_cubit.dart';
import '../../../product/presentation/cubit/product_category/product_category_cubit.dart';
import '../../../product/presentation/cubit/product_locations/product_locations_cubit.dart';
import '../../domain/usecases/check_sign_in_status_use_case.dart';
import '../cubit/yaml/yaml_cubit.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    _init();

    super.initState();
  }

  Future<void> _init() async {
    try {
      await Future.wait([
        // init locale
        BlocProvider.of<LocaleCubit>(context).init(),

        // get yaml
        BlocProvider.of<YamlCubit>(context).getYaml(),

        // delay 1 seconds
        Future.delayed(const Duration(seconds: 1)),
      ]);

      // get product categories
      BlocProvider.of<ProductCategoryCubit>(context).getCategories();

      // get product locations
      BlocProvider.of<ProductLocationsCubit>(context).getLocations();

      // check login status
      final isLogin = await _onCheckLoginStatus();

      if (!isLogin) {
        // go to onboarding page
        context.goNamed(RouteConfig.onboarding.name);

        return;
      }

      // go to main page
      context.goNamed(RouteConfig.main.name);
    } catch (error) {
      sl<ToastInfo>().showToast(
        type: ToastType.error,
        message: error.message,
      );

      Logger.error('_init error: $error');
    }
  }

  Future<bool> _onCheckLoginStatus() async {
    try {
      // check login status
      final result = await sl<CheckSignInStatusUseCase>().call(NoParams());

      return result;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: ColorConfig.primaryGradient,
        ),
        child: Stack(
          children: [
            const Center(
              child: AppLogoWidget(
                height: 180,
              ),
            ),
            Positioned(
              bottom: SizeConfig.bottomPadding,
              child: SizedBox(
                width: context.width,
                child: BlocBuilder<YamlCubit, YamlState>(
                  builder: (context, state) {
                    String? appVersion;
                    String? buildNumber;

                    if (state is YamlLoaded) {
                      appVersion = state.yaml.version;
                      buildNumber = state.yaml.buildNumber;
                    }

                    if (appVersion != null) {
                      appVersion = "v$appVersion";
                    }

                    if (buildNumber != null) {
                      buildNumber = "($buildNumber)";
                    }

                    return Text(
                      '${appVersion ?? ''} ${buildNumber ?? ''}',
                      textAlign: TextAlign.center,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
