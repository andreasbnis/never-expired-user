import 'package:expiring_products_user/features/product/presentation/cubit/product_locations/product_locations_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../product/presentation/widgets/move_location.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/validator_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../product/data/models/location_model.dart';
import '../../../product/presentation/cubit/edit_product_location/edit_product_location_cubit.dart';

class EditProductLocationPageParams {
  final LocationModel? location;

  EditProductLocationPageParams({
    this.location,
  });
}

class EditProductLocationPage extends StatelessWidget {
  final EditProductLocationPageParams? params;

  const EditProductLocationPage({
    super.key,
    this.params,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EditProductLocationCubit>(),
      child: _Body(
        params: params,
      ),
    );
  }
}

class _Body extends StatefulWidget {
  final EditProductLocationPageParams? params;

  const _Body({
    this.params,
  });

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  final _formKey = GlobalKey<FormState>();

  final _locationNameTextController = TextEditingController();

  String? _defaultLocation;

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    if (widget.params?.location?.location != null) {
      final location = widget.params!.location!.location!;
      _locationNameTextController.text = location;
      _defaultLocation = location;
    }
  }

  @override
  void dispose() {
    super.dispose();

    _locationNameTextController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProductLocationCubit, EditProductLocationState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () => context.closeKeyboard,
          child: Scaffold(
            appBar: AppBarWidget.defaultAppBar(
              context: context,
              title: context.locale.editProductLocation,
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
                  TextButton.icon(
                    icon: const Icon(Icons.drive_file_move_outline),
                    label: Text(context.locale.moveAllItemsHere),
                    onPressed: () => moveToLocation(
                      context,
                      fromLocationId: widget.params?.location?.id,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: NormalTextButtonWidget(
                          text: context.locale.cancel,
                          textColor: ColorConfig.main,
                          backgroundColor: Colors.transparent,
                          borderColor: ColorConfig.main,
                          onTap: _onCancel,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: NormalTextButtonWidget(
                          text: context.locale.save,
                          isDisabled:
                              _locationNameTextController.text.toLowerCase() ==
                                  _defaultLocation?.toLowerCase(),
                          isLoading: state is EditProductLocationLoading,
                          onTap: _onSave,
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
    );
  }

  void _onCancel() {
    Navigator.pop(context);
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
      await BlocProvider.of<EditProductLocationCubit>(context).editLocation(
        id: widget.params?.location?.id,
        name: _locationNameTextController.text,
      );

      // set default location
      setState(() {
        _defaultLocation = _locationNameTextController.text;
      });

      // show success toast
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.success(
          context.locale.editProductLocation,
        ),
      );

      // reload
      BlocProvider.of<ProductLocationsCubit>(context).getLocations();
    } catch (error) {
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(
            context.locale.editProductLocation,
          ),
          description: error.message,
        ),
      );
    }
  }
}
