import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/validator_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../product/presentation/cubit/add_product_location/add_product_location_cubit.dart';
import '../../../product/presentation/cubit/product_locations/product_locations_cubit.dart';

class AddProductLocationPage extends StatelessWidget {
  const AddProductLocationPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddProductLocationCubit>(),
      child: const _Body(),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  final _formKey = GlobalKey<FormState>();

  final _locationNameTextController = TextEditingController();

  @override
  void dispose() {
    super.dispose();

    _locationNameTextController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductLocationCubit, AddProductLocationState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () => context.closeKeyboard,
          child: Scaffold(
            appBar: AppBarWidget.defaultAppBar(
              context: context,
              title: context.locale.addProductLocation,
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            TextFormFieldWidget(
                              controller: _locationNameTextController,
                              hintText: context.locale.inputLocation,
                              // Nama lokasi maksimal 20 karakter (termasuk
                              // spasi dan tanda baca).
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(20),
                              ],
                              validator: (val) {
                                return _locationNameTextController.cannotEmpty(
                                  context: context,
                                );
                              },
                              onChanged: (val) {
                                // reload
                                setState(() {});
                              },
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '${_locationNameTextController.text.characters.length}/20',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: SizeConfig.bottomPadding,
                  ),
                  NormalTextButtonWidget(
                    text: context.locale.save,
                    width: context.width,
                    isDisabled: _formKey.currentState?.validate() != true,
                    isLoading: state is AddProductLocationLoading,
                    onTap: _onSave,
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
    );
  }

  Future<void> _onSave() async {
    try {
      // validate
      if (_formKey.currentState?.validate() != true) {
        return;
      }

      // close keyboard
      context.closeKeyboard;

      // submit
      await BlocProvider.of<AddProductLocationCubit>(context).addLocation(
        location: _locationNameTextController.text,
      );

      // show success toast
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.success(
          context.locale.addProductLocation,
        ),
      );

      // reload get locations
      BlocProvider.of<ProductLocationsCubit>(context).getLocations();

      // close this page
      Navigator.pop(context);
    } catch (error) {
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(
            context.locale.addProductLocation,
          ),
          description: error.message,
        ),
      );
    }
  }
}
