import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/onboarding_item_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/widgets/buttons/normal_text_icon_button_widget.dart';
import '../../../../shared/widgets/languages/swicth_language_widget.dart';
import '../../../../shared/widgets/logo/app_logo_widget.dart';
import '../cubit/onboarding/onboarding_cubit.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<OnboardingCubit>(),
      child: const _Body(),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: SizeConfig.topPadding,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.horizontalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: context.height * 0.1,
                            ),
                          ),
                          const SwicthLanguageWidget(),
                        ],
                      ),
                      const AppLogoWidget(
                        height: 60,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      AnimatedSmoothIndicator(
                        activeIndex: state.currentItem.index,
                        count: OnboardingItem.values.length,
                        effect: const ExpandingDotsEffect(
                          dotColor: ColorConfig.divider,
                          activeDotColor: ColorConfig.black1,
                          dotWidth: 8,
                          dotHeight: 8,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged:
                        BlocProvider.of<OnboardingCubit>(context).onChanged,
                    children: OnboardingItem.values
                        .map(
                          (item) => Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.horizontalPadding,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title(context),
                                  style: TextStyleConfig.title,
                                ),
                                SizedBox(
                                  height: context.height * 0.05,
                                ),
                                Expanded(
                                  child: Center(
                                    child: SvgPicture.asset(
                                      item.imageSvgPath,
                                      width: context.width * 0.7,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: context.height * 0.05,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                  ),
                                  child: Text(
                                    item.description(context),
                                    textAlign: TextAlign.center,
                                    style:
                                        TextStyleConfig.description2.copyWith(
                                      color: ColorConfig.textGrey3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                SizedBox(
                  height: context.height * 0.05,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.horizontalPadding,
                  ),
                  child: NormalTextIconButtonWidget(
                    title: state.currentItem.index <
                            OnboardingItem.values.length - 1
                        ? 'Next'
                        : 'Sign Up',
                    iconData: Icons.arrow_forward_ios,
                    onTap: () {
                      if (state.currentItem.index <
                          OnboardingItem.values.length - 1) {
                        // next page
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        // Navigate to sign up page
                        context.goNamed(RouteConfig.signUp.name);
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: SizeConfig.bottomPadding,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
