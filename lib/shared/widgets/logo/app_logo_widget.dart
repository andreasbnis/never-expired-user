import 'package:flutter/material.dart';

import '../../configs/asset_path.dart';

class AppLogoWidget extends StatelessWidget {
  final double height;

  const AppLogoWidget({
    super.key,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AssetPath.appLogo,
      height: height,
    );
  }
}
