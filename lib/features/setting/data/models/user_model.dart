import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String? fcmToken;

  const UserModel({
    super.id,
    super.email,
    super.name,
    this.fcmToken,
  });

  factory UserModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    return UserModel(
      id: json['id'] ?? id,
      email: json['email'],
      name: json['name'],
      fcmToken: json['fcm_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'fcm_token': fcmToken,
    };
  }
}
