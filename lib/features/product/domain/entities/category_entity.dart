import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String? id;
  final String? category;
  final Timestamp? created;
  final Timestamp? updated;

  const CategoryEntity({
    this.id,
    this.category,
    this.created,
    this.updated,
  });

  @override
  List<Object?> get props => [
        id,
        category,
        created,
        updated,
      ];
}
