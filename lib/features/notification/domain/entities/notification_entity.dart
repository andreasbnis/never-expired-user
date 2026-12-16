import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final String? id;
  final String? title;
  final String? body;
  final String? type;
  final String? productName;
  final bool? isRead;
  final Timestamp? created;

  const NotificationEntity({
    this.id,
    this.title,
    this.body,
    this.type,
    this.productName,
    this.isRead,
    this.created,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        body,
        type,
        productName,
        isRead,
        created,
      ];
}
