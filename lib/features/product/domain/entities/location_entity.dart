import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class LocationEntity extends Equatable {
  final String? id;
  final String? location;
  final Timestamp? created;
  final Timestamp? updated;

  const LocationEntity({
    this.id,
    this.location,
    this.created,
    this.updated,
  });

  @override
  List<Object?> get props => [
        id,
        location,
        created,
        updated,
      ];
}
