import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../../configs/asset_path.dart';
import '../../extensions/context_parsing.dart';
import '../buttons/small_text_button_widget.dart';
import 'dialog_widget.dart';

class WarningDialogWidget extends StatelessWidget {
  final String title;
  final String description;
  final Function()? onClose;

  const WarningDialogWidget({
    super.key,
    required this.title,
    required this.description,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return DialogWidget(
      title: title,
      description: description,
      imageWidget: SvgPicture.asset(
        AssetPath.warningIllustration,
        fit: BoxFit.cover,
        width: 210,
      ),
      buttonWidget: SmallTextButtonWidget(
        text: context.locale.confirm,
        onTap: onClose,
      ),
    );
  }
}
