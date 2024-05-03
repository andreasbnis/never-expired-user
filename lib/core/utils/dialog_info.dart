import 'package:flutter/material.dart';

abstract class DialogInfo {
  Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
  });
}

class DialogInfoImpl implements DialogInfo {
  @override
  Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
  }) async {
    return await showDialog<T>(
      context: context,
      builder: (context) {
        return child;
      },
    );
  }
}
