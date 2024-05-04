import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/logo/app_logo_widget.dart';

class AuthAppBarWidget extends StatelessWidget {
  const AuthAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (context.isFirstRoute != true) ...[
          const Spacer(),
          const SizedBox(
            width: 25,
          ),
        ],
        const AppLogoWidget(
          height: 40,
        ),
        const SizedBox(
          width: 10,
        ),
        const Text(
          'Expiring Products',
          style: TextStyleConfig.title4,
        ),
        if (context.isFirstRoute != true) ...[
          const Spacer(),
          InkWell(
            child: const Icon(
              Icons.close,
            ),
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ],
    );
  }
}
