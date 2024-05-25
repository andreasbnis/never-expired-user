import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/observers/logger.dart';
import '../models/location_model.dart';

abstract class LocationRemoteDataSource {
  Future<List<LocationModel>> getLocations();
  Future<void> addLocation({
    required LocationModel location,
  });
  Future<void> editLocation({
    required String? id,
    required String name,
  });
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;

  LocationRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });

  @override
  Future<List<LocationModel>> getLocations() async {
    try {
      Logger.info('getLocations');

      final user = firebaseAuth.currentUser;

      final locationsCollection = firebaseFirestore
          .collection('users')
          .doc(user?.uid)
          .collection('locations');

      final locations = await locationsCollection.get();
      Logger.success('getLocations locations: $locations');

      return locations.docs.map((doc) {
        return LocationModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getLocations error: $error');

      rethrow;
    }
  }

  @override
  Future<void> addLocation({
    required LocationModel location,
  }) async {
    try {
      Logger.info('addLocation location: $location');

      final user = firebaseAuth.currentUser;

      final locationsCollection = firebaseFirestore
          .collection('users')
          .doc(user?.uid)
          .collection('locations');

      final result = await locationsCollection.add(
        location.addLocationJson(),
      );
      Logger.success('addLocation result: $result');
    } catch (error) {
      Logger.error('addLocation error: $error');

      rethrow;
    }
  }

  @override
  Future<void> editLocation({
    required String? id,
    required String name,
  }) async {
    try {
      Logger.info('editLocation id: $id, name: $name');

      final user = firebaseAuth.currentUser;

      final locationsCollection = firebaseFirestore
          .collection('users')
          .doc(user?.uid)
          .collection('locations');

      final location = locationsCollection.doc(id);

      await location.update({
        'location': name,
        'updated': Timestamp.now(),
      });
      Logger.success('editLocation');
    } catch (error) {
      Logger.error('editLocation error: $error');

      rethrow;
    }
  }
}
