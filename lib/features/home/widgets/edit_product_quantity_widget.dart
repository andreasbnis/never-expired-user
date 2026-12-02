import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/toast_info.dart';
import '../../../service_locator.dart';
import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/configs/toast_type_parsing.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/object_parsing.dart';
import '../../../shared/extensions/product_quantity_parsing.dart';
import '../../../shared/extensions/string_parsing.dart';
import '../../../shared/extensions/validator_parsing.dart';
import '../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../shared/widgets/dialogs/confirmation_dialog_widget.dart';
import '../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../product/data/models/product_model.dart';
import '../../product/data/models/stock_allocation.dart';
import '../../product/presentation/widgets/select_stock_reason_widget.dart';
import '../../product/presentation/cubit/my_products/my_products_cubit.dart';
import 'product_quantity_button_widget.dart';

class EditProductQuantityWidget extends StatefulWidget {
  final ProductModel product;

  const EditProductQuantityWidget({
    super.key,
    required this.product,
  });

  @override
  State<EditProductQuantityWidget> createState() =>
      _EditProductQuantityWidgetState();
}

class _EditProductQuantityWidgetState extends State<EditProductQuantityWidget> {
  final _formKey = GlobalKey<FormState>();

  final _quantityTextController = TextEditingController();

  String _activeQuantity = "0";

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    _quantityTextController.text = "${widget.product.quantity?.toInt() ?? 0}";

    _activeQuantity = _quantityTextController.text;
  }

  @override
  void dispose() {
    super.dispose();

    _quantityTextController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Also handle native back button
    return Column(
      children: [
        AppBarWidget.bottomSheet(
          title: context.locale.editQuantity,
          context: context,
          iconColor: Colors.black,
          titleColor: Colors.black,
          onClose: () {
            Navigator.pop(context, _activeQuantity.toInt);
          },
        ),
        SizedBox(
          height: SizeConfig.topPadding,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.horizontalPadding,
            ),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ProductQuantityButtonWidget(
                        action: ProductQuantityAction.remove,
                        onTap: _onDecrement,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        width: 100,
                        child: TextFormFieldWidget(
                          controller: _quantityTextController,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          validator: (_) {
                            return _quantityTextController.validateOnlyNumber(
                              context: context,
                              isRequired: true,
                            );
                          },
                          onChanged: (_) {
                            // reload
                            setState(() {});
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      ProductQuantityButtonWidget(
                        action: ProductQuantityAction.add,
                        onTap: _onIncrement,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.horizontalPadding,
          ),
          child: Row(
            children: [
              Expanded(
                child: NormalTextButtonWidget(
                  text: context.locale.reset,
                  borderColor: ColorConfig.main,
                  backgroundColor: Colors.transparent,
                  textColor: ColorConfig.main,
                  onTap: _onReset,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: NormalTextButtonWidget(
                  text: context.locale.confirm,
                  isDisabled: _quantityTextController.text == _activeQuantity ||
                      _formKey.currentState?.validate() != true,
                  onTap: _onConfirm,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: SizeConfig.bottomPadding,
        ),
      ],
    );
  }

  void _onDecrement() {
    final quantity = _quantityTextController.text.toInt ?? 0;

    setState(() {
      _quantityTextController.text = quantity > 0 ? "${quantity - 1}" : "0";
    });
  }

  void _onIncrement() {
    final quantity = _quantityTextController.text.toInt ?? 0;

    setState(() {
      _quantityTextController.text = "${quantity + 1}";
    });
  }

  void _onReset() {
    setState(() {
      _quantityTextController.text = _activeQuantity;
    });
  }

  Future<void> _onConfirm() async {
    try {
      if (_formKey.currentState?.validate() != true) {
        return;
      }

      final newQuantity = _quantityTextController.text.toInt ?? 0;

      // jumlah berkurang: tanyakan alasannya (terpakai, dibuang, dll.)
      StockReason? reason;
      if (newQuantity < (_activeQuantity.toInt ?? 0)) {
        reason = await context.showDialog<StockReason?>(
          child: const SelectStockReasonWidget(),
        );
        if (reason == null) {
          return;
        }
      }

      if (newQuantity < 1) {
        // show confirmation dialog
        final isConfirm = await context.showDialog<bool?>(
          child: ConfirmationDialogWidget(
            title: context.locale.confirmChangeQuantity,
            description: context.locale.deleteProductBecauseQuantityLessThanOne,
            onConfirm: () {
              Navigator.of(context).pop(true);
            },
          ),
        );
        if (isConfirm != true) {
          return;
        }
      }

      // show fullscreen loading
      context.showFullScreenLoading();

      // update product quantity
      await BlocProvider.of<MyProductsCubit>(context).updateQuantity(
        product: widget.product,
        newQuantity: newQuantity,
        reason: reason,
      );

      // show toast
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.success(
          context.locale.editQuantity,
        ),
      );

      if (newQuantity < 1) {
        // close edit product quantity
        Navigator.of(context).pop(newQuantity);
      } else {
        // update active quantity
        setState(() {
          _activeQuantity = _quantityTextController.text;
        });
      }
    } catch (error) {
      // close  fullscreen loading
      context.hideFullScreenLoading;

      // show error dialog
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.signUpError,
          description: error.message,
        ),
      );
    } finally {
      // close  fullscreen loading
      context.hideFullScreenLoading;
    }
  }
}
