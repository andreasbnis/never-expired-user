import 'package:flutter/material.dart';

import '../../configs/color_config.dart';
import '../../configs/size_config.dart';
import '../../configs/text_style_config.dart';
import '../../extensions/context_parsing.dart';
import '../../extensions/string_parsing.dart';

class AppBarWidget {
  static AppBar defaultAppBar({
    String? title,
    Widget? titleWidget,
    required BuildContext context,
    Color? backgroundColor,
    Color? titleColor,
    Color? iconColor,
    Function()? onBack,
    List<Widget>? actions,
  }) {
    final isFirstRoute = ModalRoute.of(context)?.isFirst;

    return AppBar(
      backgroundColor: backgroundColor,
      centerTitle: false,
      leadingWidth: 40,
      leading: (isFirstRoute == null || isFirstRoute == true)
          ? null
          : IconButton(
              padding: EdgeInsets.only(
                left: SizeConfig.horizontalPadding,
              ),
              icon: Icon(
                Icons.arrow_back,
                color: iconColor,
              ),
              onPressed: () {
                if (onBack != null) {
                  onBack();
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
      title: titleWidget ??
          Text(
            title?.toCapitalizes() ?? '',
            style: TextStyleConfig.title4.copyWith(
              color: titleColor,
            ),
          ),
      actions: actions != null && actions.isNotEmpty
          ? [
              ...actions,
              const SizedBox(
                width: 10,
              ),
            ]
          : null,
    );
  }

  static Widget withCloseButton({
    required String title,
    required BuildContext context,
    Color? backgroundColor,
    Color? titleColor,
    Color? iconColor,
    Function()? onClose,
  }) {
    return Container(
      width: context.width,
      height: 50,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.horizontalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              title,
              style: TextStyleConfig.title4.copyWith(
                color: titleColor,
              ),
            ),
          ),
          Positioned(
            right: 0,
            child: IconButton(
              icon: Icon(
                Icons.close,
                color: iconColor,
              ),
              onPressed: () {
                if (onClose != null) {
                  onClose();
                } else {
                  Navigator.of(context).pop();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  static Widget bottomSheet({
    required String title,
    required BuildContext context,
    Color? backgroundColor,
    Color? titleColor,
    Color? iconColor,
    Function()? onClose,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 4,
        ),
        Container(
          height: 6,
          width: 60,
          decoration: BoxDecoration(
            color: ColorConfig.textGrey1,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        Container(
          width: context.width,
          height: 60,
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.horizontalPadding,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: const Border(
              bottom: BorderSide(
                color: ColorConfig.divider,
              ),
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                title.toCapitalizes(),
                style: TextStyleConfig.title4.copyWith(
                  color: titleColor,
                ),
              ),
              Positioned(
                right: 0,
                child: IconButton(
                  icon: Icon(
                    Icons.close,
                    color: iconColor,
                  ),
                  onPressed: () {
                    if (onClose != null) {
                      onClose();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
