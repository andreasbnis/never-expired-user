import 'package:flutter/material.dart';

class WebviewPageParams {
  final String? url;
  final String title;

  const WebviewPageParams({
    required this.url,
    required this.title,
  });
}

class WebviewPage extends StatelessWidget {
  final WebviewPageParams? params;

  const WebviewPage({
    super.key,
    required this.params,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
