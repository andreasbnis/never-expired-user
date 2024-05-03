import 'package:flutter/material.dart';

class SafeAreaDialogWidget extends StatelessWidget {
  final Widget child;

  const SafeAreaDialogWidget({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
        vertical: 20,
      ),
      child: SafeArea(
        top: false,
        left: false,
        right: false,
        child: child,
      ),
    );
  }
}
