import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../configs/asset_path.dart';
import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';
import '../../extensions/context_parsing.dart';

class StateErrorWidget extends StatelessWidget {
  final String? title;
  final String? description;

  const StateErrorWidget({
    super.key,
    this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AssetPath.errorIllustration,
          width: 250,
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          '${title ?? context.locale.somethingWentWrong}!',
          style: TextStyleConfig.title4.copyWith(
            color: ColorConfig.redError,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 5,
        ),
        Text(
          '${description ?? context.locale.pleaseTryAgainLater}!',
          style: TextStyleConfig.description4.copyWith(
            color: ColorConfig.black3,
          ),
          textAlign: TextAlign.center,
          maxLines: 5,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
