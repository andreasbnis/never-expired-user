import '../../domain/entities/location_entity.dart';

class LocationModel extends LocationEntity {
  const LocationModel({
    super.id,
    super.location,
    super.created,
    super.updated,
  });

  factory LocationModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    return LocationModel(
      id: json['id'] ?? id,
      location: json['location'],
      created: json['created'],
      updated: json['updated'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location,
      'created': created,
      'updated': updated,
    };
  }

  Map<String, dynamic> addLocationJson() {
    return {
      'location': location,
      'created': created,
      'updated': updated,
    };
  }
}
