import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    super.id,
    super.title,
    super.body,
    super.isRead,
    super.type,
    super.created,
  });

  factory NotificationModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    return NotificationModel(
      id: id ?? json['id'],
      title: json['title'],
      body: json['body'],
      isRead: json['is_read'],
      type: json['type'],
      created: json['created'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'is_read': isRead,
      'type': type,
      'created': created,
    };
  }
}
