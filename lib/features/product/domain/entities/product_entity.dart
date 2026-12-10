import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import 'category_entity.dart';
import 'location_entity.dart';

class ProductEntity extends Equatable {
  final String? id;
  final String? productId;
  final String? barcode;
  final String? name;
  final String? description;
  final String? frontImageUrl;
  final String? backImageUrl;
  final CategoryEntity? category;
  final double? weightPerUnit;
  final String? unit;
  final Timestamp? created;
  final Timestamp? updated;

  // for user product
  final double? quantity;
  final LocationEntity? location;
  final Timestamp? expiryDate;
  final String? batchCode;
  final double? initialQuantity;
  final double? purchasePrice;

  // for user who submit new product
  final String? submitStatus;

  // recall aktif: {id, reason, product_name, source_url} (diset server)
  final Map<String, dynamic>? recall;

  bool get isRecalled => recall != null;

  const ProductEntity({
    this.id,
    this.productId,
    this.barcode,
    this.name,
    this.description,
    this.frontImageUrl,
    this.backImageUrl,
    this.category,
    this.weightPerUnit,
    this.unit,
    this.created,
    this.updated,
    this.quantity,
    this.location,
    this.expiryDate,
    this.batchCode,
    this.initialQuantity,
    this.purchasePrice,
    this.submitStatus,
    this.recall,
  });

  @override
  List<Object?> get props => [
        recall?['id'],
        id,
        productId,
        barcode,
        name,
        description,
        frontImageUrl,
        backImageUrl,
        category,
        weightPerUnit,
        unit,
        created,
        updated,
        quantity,
        location,
        expiryDate,
        batchCode,
        initialQuantity,
        purchasePrice,
        submitStatus,
      ];
}
