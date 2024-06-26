import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/observers/logger.dart';
import '../models/ads_model.dart';

abstract class AdsRemoteDataSource {
  Future<List<AdsModel>> getAds();
}

class AdsRemoteDatasourceImpl implements AdsRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;

  AdsRemoteDatasourceImpl({
    required this.firebaseFirestore,
  });

  @override
  Future<List<AdsModel>> getAds() async {
    try {
      Logger.info('getAds');

      final ads = await firebaseFirestore.collection('ads').get();
      Logger.success('getAds ads $ads');

      return ads.docs.map((doc) {
        return AdsModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getAds error: $error');

      rethrow;
    }
  }
}
