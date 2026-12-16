import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    super.id,
    super.title,
    super.body,
    super.isRead,
    super.type,
    super.productName,
    super.created,
  });

  factory NotificationModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    // server menyimpan {notification: {title, body}, data: {...}};
    // data lama bisa berbentuk datar {title, body}.
    final nested = json['notification'] is Map
        ? Map<String, dynamic>.from(json['notification'])
        : const <String, dynamic>{};
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'])
        : const <String, dynamic>{};
    final title = (json['title'] ?? nested['title'])?.toString();
    final body = (json['body'] ?? nested['body'])?.toString();
    String? productName = data['product_name']?.toString();
    if ((productName == null || productName.isEmpty) && body != null) {
      productName = RegExp(r'^Your product (.+) has been approved')
          .firstMatch(body)
          ?.group(1);
    }
    return NotificationModel(
      id: id ?? json['id'],
      title: title,
      body: body,
      productName: productName,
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
