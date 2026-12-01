import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/toast_info.dart';
import '../../../../../service_locator.dart';
import '../../../../../shared/configs/color_config.dart';
import '../../../../../shared/configs/route_config.dart';
import '../../../../../shared/configs/size_config.dart';
import '../../../../../shared/configs/text_style_config.dart';
import '../../../../../shared/configs/toast_type_parsing.dart';
import '../../../../../shared/extensions/add_product_step_parsing.dart';
import '../../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../../../shared/extensions/context_parsing.dart';
import '../../../../../shared/extensions/object_parsing.dart';
import '../../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../../shared/widgets/dialogs/confirmation_dialog_widget.dart';
import '../../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../../shared/widgets/indicators/circular_page_indicator_widget.dart';
import '../../../../main/presentation/pages/main_page.dart';
import '../../../data/models/product_model.dart';
import '../../cubit/add_product/add_product_cubit.dart';

class AddProductPageParams {
  final ProductModel? product;
  final AddProductType addProductType;

  const AddProductPageParams({
    required this.product,
    required this.addProductType,
  });
}

class AddProductPage extends StatelessWidget {
  final AddProductPageParams? params;

  const AddProductPage({
    super.key,
    this.params,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddProductCubit>(),
      child: _Body(
        params: params,
      ),
    );
  }
}

class _Body extends StatefulWidget {
  final AddProductPageParams? params;

  const _Body({
    required this.params,
  });

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();

    int initialPage = 0;

    if (widget.params != null) {
      final type = widget.params!.addProductType;
      final product = widget.params!.product;
      BlocProvider.of<AddProductCubit>(context).init(
        type: type,
        product: product,
      );

      if (type == AddProductType.add && product != null) {
        initialPage = AddProductStep.third.index;
      }
    }

    _pageController = PageController(
      initialPage: initialPage,
    );
  }

  @override
  void dispose() {
    super.dispose();

    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.params == null) {
      return const Scaffold(
        body: Center(
          child: Text('Params is null'),
        ),
      );
    }

    return GestureDetector(
      onTap: () => context.closeKeyboard,
      child: BlocConsumer<AddProductCubit, AddProductState>(
        listener: (context, state) {
          // reload
          setState(() {});
        },
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              if (didPop) {
                return;
              }

              _onBack(
                currentStep: state.currentStep,
              );
            },
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  widget.params!.addProductType.appbarTitle(context),
                ),
              ),
              body: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.currentStep.title(context),
                                style: TextStyleConfig.title4.copyWith(
                                  color: ColorConfig.black3,
                                ),
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                "${context.locale.next} - ${state.currentStep.nextStep()?.title(context) ?? context.locale.saveData}",
                                style: TextStyleConfig.description5.copyWith(
                                  color: ColorConfig.textGrey3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        CircularPageIndicatorWidget(
                          currentPage: state.currentStep.index + 1,
                          totalPage: AddProductStep.values.length,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: AddProductStep.values
                            .map(
                              (step) => step.stepWidget,
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        if (state.currentStep != AddProductStep.first) ...[
                          // if not first step, show back button
                          Expanded(
                            child: NormalTextButtonWidget(
                              text: context.locale.back,
                              borderColor: ColorConfig.main,
                              backgroundColor: Colors.white,
                              textColor: ColorConfig.main,
                              onTap: () {
                                _onBack(
                                  currentStep: state.currentStep,
                                );
                              },
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                        Expanded(
                          child: NormalTextButtonWidget(
                            text: state.currentStep.confirmButtonText(context),
                            width: context.width,
                            onTap: () {
                              _onNext(
                                state: state,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: SizeConfig.bottomPadding,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _onNext({
    required AddProductState state,
  }) async {
    final currentStep = state.currentStep;
    final addType = state.type;

    // validate
    switch (currentStep) {
      case AddProductStep.first:
        switch (addType) {
          case AddProductType.submitNew:
            if (state.frontImage == null || state.backImage == null) {
              sl<ToastInfo>().showToast(
                type: ToastType.warning,
                message: context.locale.photosRequired,
              );
              return;
            }
            break;
          case AddProductType.add:
            break;
        }

        break;
      case AddProductStep.second:
        if (state.secondStepFormKey.currentState?.validate() != true) {
          return;
        }
        break;
      case AddProductStep.third:
        if (state.location == null ||
            state.thirdStepFormKey.currentState?.validate() != true) {
          return;
        }

        break;
      case AddProductStep.last:
        break;
    }

    if (_pageController.page != AddProductStep.values.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      BlocProvider.of<AddProductCubit>(context).onNextStep(
        step: currentStep.nextStep(),
      );
    } else {
      // show dialog confirmation
      final isConfirm = await context.showDialog(
        child: ConfirmationDialogWidget(
          title:
              '${context.locale.areYouSureWantSave(context.locale.product)}?',
          description: "${context.locale.makeSureDataIsCorrect}.",
          onClose: () {
            Navigator.of(context).pop(false);
          },
          onConfirm: () {
            Navigator.of(context).pop(true);
          },
        ),
      );

      if (!isConfirm) {
        return;
      }

      // submit data
      _onSubmitNewProduct(
        state: state,
      );
    }
  }

  Future<void> _onBack({
    required AddProductStep currentStep,
  }) async {
    if (_pageController.page != 0) {
      // back to previous step
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      BlocProvider.of<AddProductCubit>(context).onBackStep(
        step: currentStep.previousStep(),
      );
    } else {
      // show dialog confirmation
      final isConfirm = await context.showDialog<bool?>(
        child: ConfirmationDialogWidget(
          title: '${context.locale.areYouSureWantBack}?',
          description: "${context.locale.allYourFilledDataWillBeLose}.",
          onClose: () {
            Navigator.of(context).pop(false);
          },
          onConfirm: () {
            Navigator.of(context).pop(true);
          },
        ),
      );

      if (isConfirm != true) {
        return;
      }

      // back to previous page
      Navigator.of(context).pop();
    }
  }

  Future<void> _onSubmitNewProduct({
    required AddProductState state,
  }) async {
    try {
      // show loading
      context.showFullScreenLoading();

      // submit product
      await BlocProvider.of<AddProductCubit>(context).submitProduct();

      // hide loading
      context.hideFullScreenLoading;

      String title = '';
      String description = '';
      switch (state.type) {
        case AddProductType.add:
          title = context.locale.success(context.locale.addProduct);
          description = context.locale.refreshTheProducts;
          break;
        case AddProductType.submitNew:
          title = context.locale.success(context.locale.submitProduct);
          description = context.locale.weWillReviewYourProduct;
          break;
      }

      // show success dialog
      await context.showDialog(
        child: ErrorDialogWidget(
          title: title,
          description: description,
        ),
      );

      final addProductType = widget.params!.addProductType;
      switch (addProductType) {
        case AddProductType.submitNew:
          // go to main page with history product tab
          context.goNamed(RouteConfig.main.name, extra: {
            'params': const MainPageParams(
              bottomNavigation: BottomNavigationItem.historyProduct,
            ),
          });
          break;
        case AddProductType.add:
          // go to main page with home tab
          context.goNamed(RouteConfig.main.name, extra: {
            'params': const MainPageParams(
              bottomNavigation: BottomNavigationItem.home,
            ),
          });
          break;
      }
    } catch (error) {
      String title = '';
      switch (state.type) {
        case AddProductType.add:
          title = context.locale.failed(context.locale.addProduct);

          break;
        case AddProductType.submitNew:
          title = context.locale.failed(context.locale.submitProduct);

          break;
      }
      context.showDialog(
        child: ErrorDialogWidget(
          title: title,
          description: error.message,
        ),
      );
    } finally {
      // hide loading
      context.hideFullScreenLoading;
    }
  }
}
