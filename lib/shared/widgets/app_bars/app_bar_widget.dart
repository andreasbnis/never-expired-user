import 'package:flutter/material.dart';

class AppBarWidget {
  static AppBar withCloseButton({
    required String title,
    required BuildContext context,
    Color? backgroundColor,
    Color? titleColor,
    Color? iconColor,
    Function()? onClose,
  }) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: titleColor,
        ),
      ),
      centerTitle: true,
      backgroundColor: backgroundColor,
      iconTheme: IconThemeData(
        color: iconColor,
      ),
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(
            Icons.close,
          ),
          onPressed: () {
            if (onClose != null) {
              onClose();
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
      ],
    );
  }
}
