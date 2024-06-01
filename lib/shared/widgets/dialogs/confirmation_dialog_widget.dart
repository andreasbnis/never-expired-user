import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../configs/asset_path.dart';
import '../../extensions/context_parsing.dart';
import '../buttons/small_text_button_widget.dart';
import 'dialog_widget.dart';

class ConfirmationDialogWidget extends StatelessWidget {
  final String title;
  final String description;
  final Function()? onConfirm;
  final Function()? onClose;

  const ConfirmationDialogWidget({
    super.key,
    required this.title,
    required this.description,
    this.onConfirm,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: title,
      description: description,
      imageWidget: SvgPicture.asset(
        AssetPath.wellDoneIllustration,
        fit: BoxFit.cover,
        width: 150,
      ),
      buttonWidget: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SmallTextButtonWidget(
            text: context.locale.confirm,
            width: context.width,
            onTap: () {
              if (onConfirm != null) {
                onConfirm!();

                return;
              }

              Navigator.of(context).pop();
            },
          ),
          const SizedBox(
            height: 10,
          ),
          SmallTextButtonWidget(
            text: context.locale.cancel,
            width: context.width,
            backgroundColor: Colors.transparent,
            textColor: Colors.black,
            borderColor: Colors.black,
            onTap: () {
              if (onClose != null) {
                onClose!();

                return;
              }

              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
