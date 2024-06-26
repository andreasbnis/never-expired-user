import 'package:equatable/equatable.dart';

class AdsEntity extends Equatable {
  final String? id;
  final String? location;
  final String? type;
  final String? url;
  final String? redirectUrl;

  const AdsEntity({
    this.id,
    this.location,
    this.type,
    this.url,
    this.redirectUrl,
  });

  // from map
  factory AdsEntity.fromMap(Map<String, dynamic> map) {
    return AdsEntity(
      id: map['id'],
      location: map['location'],
      type: map['type'],
      url: map['url'],
      redirectUrl: map['redirect_url'],
    );
  }

  // to map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'location': location,
      'type': type,
      'url': url,
      'redirect_url': redirectUrl,
    };
  }

  @override
  List<Object?> get props => [
        id,
        location,
        type,
        url,
        redirectUrl,
      ];
}
