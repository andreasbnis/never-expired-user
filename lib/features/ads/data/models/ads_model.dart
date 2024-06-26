import '../../domain/entities/ads_entity.dart';

class AdsModel extends AdsEntity {
  const AdsModel({
    super.id,
    super.type,
    super.location,
    super.url,
    super.redirectUrl,
  });

  factory AdsModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    return AdsModel(
      id: id ?? json['id'],
      type: json['type'],
      location: json['location'],
      url: json['url'],
      redirectUrl: json['redirect_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'location': location,
      'url': url,
      'redirect_url': redirectUrl,
    };
  }

  AdsModel copyWith({
    String? id,
    String? type,
    String? location,
    String? url,
    String? redirectUrl,
  }) {
    return AdsModel(
      id: id ?? this.id,
      type: type ?? this.type,
      location: location ?? this.location,
      url: url ?? this.url,
      redirectUrl: redirectUrl ?? this.redirectUrl,
    );
  }
}
