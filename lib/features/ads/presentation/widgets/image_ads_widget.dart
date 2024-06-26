import 'package:flutter/material.dart';

import '../../../../core/utils/open_app_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/widgets/images/network_image_widget.dart';

class ImageAdsWidget extends StatelessWidget {
  final String url;
  final String? redirectUrl;

  const ImageAdsWidget({
    super.key,
    required this.url,
    this.redirectUrl,
  });

  @override
  Widget build(BuildContext context) {
    return NetworkImageWidget(
      imageUrl: url,
      fit: BoxFit.cover,
      size: Size.infinite,
      onTap: _onRedirectUrl,
    );
  }

  void _onRedirectUrl() {
    if (redirectUrl != null && redirectUrl!.isNotEmpty) {
      // open url
      sl<OpenAppInfo>().openLink(
        url: redirectUrl!,
      );
    }
  }
}
