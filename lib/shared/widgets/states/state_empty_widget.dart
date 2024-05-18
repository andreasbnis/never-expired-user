import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../configs/asset_path.dart';
import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';
import '../../extensions/context_parsing.dart';
import '../buttons/small_text_button_widget.dart';

class StateEmptyWidget extends StatelessWidget {
  final String? title;
  final String? description;
  final String? buttonText;
  final Function()? onTapButton;

  const StateEmptyWidget({
    super.key,
    this.title,
    this.description,
    this.buttonText,
    this.onTapButton,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AssetPath.emptyIllustration,
          width: 250,
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          '${title ?? context.locale.dataNotFound}!',
          style: TextStyleConfig.title4.copyWith(
            color: ColorConfig.black2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 5,
        ),
        Text(
          '${description ?? context.locale.ifDataExistWillShowHere}!',
          style: TextStyleConfig.description4.copyWith(
            color: ColorConfig.black3,
          ),
          textAlign: TextAlign.center,
        ),
        if (buttonText != null && buttonText!.isNotEmpty) ...[
          const SizedBox(
            height: 20,
          ),
          SmallTextButtonWidget(
            text: buttonText,
            width: context.width * 0.6,
            onTap: onTapButton,
          ),
        ],
      ],
    );
  }
}
