import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract class LocalPickerInfo {
  Future<File?> selectImage({
    required ImageSource imageSource,
  });
}

class LocalPickerInfoImpl implements LocalPickerInfo {
  final ImagePicker imagePicker;

  const LocalPickerInfoImpl({
    required this.imagePicker,
  });

  @override
  Future<File?> selectImage({
    required ImageSource imageSource,
  }) async {
    try {
            final XFile? result = await imagePicker.pickImage(
        source: imageSource,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );

      if (result == null) {
        return null;
      }

      return File(result.path);
    } catch (_) {
      rethrow;
    }
  }
}
