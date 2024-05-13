import 'dart:io';

import 'package:expiring_products_user/core/utils/directory_info.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../observers/logger.dart';

abstract class ImageCompressInfo {
  Future<File?> compressImage({
    required File file,
  });
}

class ImageCompressInfoImpl implements ImageCompressInfo {
  final DirectoryInfo directoryInfo;

  const ImageCompressInfoImpl({
    required this.directoryInfo,
  });

  @override
  Future<File?> compressImage({
    required File file,
  }) async {
    try {
      Logger.info('compressImage file $file, size ${file.lengthSync()}');

      // create new directory for compressed image
      final Directory? directory = await directoryInfo.documentsDirectory;
      if (directory == null) {
        throw Exception('Failed to get documents directory');
      }

      final result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        directory.path,
        quality: 50,
      );
      Logger.info('compressImage result $result');
      if (result == null) {
        throw Exception('Failed to compress image');
      }

      final resultFile = File(result.path);
      Logger.info('compressImage size ${resultFile.lengthSync()}');

      return resultFile;
    } catch (error) {
      Logger.error('compressImage error $error');

      rethrow;
    }
  }
}
