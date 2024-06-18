import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../shared/extensions/dynamic_parsing.dart';
import '../../../../shared/extensions/submit_product_status_parsing.dart';
import '../../domain/entities/product_entity.dart';
import 'category_model.dart';
import 'location_model.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    super.id,
    super.productId,
    super.barcode,
    super.name,
    super.description,
    super.frontImageUrl,
    super.backImageUrl,
    super.category,
    super.weightPerUnit,
    super.unit,
    super.created,
    super.updated,
    super.quantity,
    super.location,
    super.expiryDate,
    super.submitStatus,
  });

  bool get isGlobalProduct {
    // assume if submit status is null or empty, it is not live products
    if (submitStatus == null || submitStatus!.isEmpty) {
      return true;
    }

    final status = SubmitProductStatusParsing.parse(submitStatus);
    // assume if submit status is pending, it is not live products
    return status != SubmitProductStatus.pending;
  }

  factory ProductModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
    String? productId,
  }) {
    return ProductModel(
      id: json['id'] ?? id,
      productId: json['product_id'] ?? productId,
      barcode: json['barcode'],
      name: json['name'],
      description: json['description'],
      frontImageUrl: json['front_image_url'],
      backImageUrl: json['back_image_url'],
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(
              json['category'],
            ),
      weightPerUnit: DynamicParsing(json['weight_per_unit']).dynamicToDouble,
      unit: json['unit'],
      created: json['created'],
      updated: json['updated'],
      quantity: DynamicParsing(json['quantity']).dynamicToDouble,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(
              json['location'],
            ),
      expiryDate: json['expiry_date'],
      submitStatus: json['submit_status'],
    );
  }

  ProductModel copyWith({
    String? id,
    String? productId,
    String? barcode,
    String? name,
    String? description,
    String? frontImageUrl,
    String? backImageUrl,
    CategoryModel? category,
    double? weightPerUnit,
    String? unit,
    Timestamp? created,
    Timestamp? updated,
    double? quantity,
    LocationModel? location,
    Timestamp? expiryDate,
    String? submitStatus,
  }) {
    return ProductModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      description: description ?? this.description,
      frontImageUrl: frontImageUrl ?? this.frontImageUrl,
      backImageUrl: backImageUrl ?? this.backImageUrl,
      category: category ?? this.category,
      weightPerUnit: weightPerUnit ?? this.weightPerUnit,
      unit: unit ?? this.unit,
      created: created ?? this.created,
      updated: updated ?? this.updated,
      quantity: quantity ?? this.quantity,
      location: location ?? this.location,
      expiryDate: expiryDate ?? this.expiryDate,
      submitStatus: submitStatus ?? this.submitStatus,
    );
  }

  Map<String, dynamic> addProductJson() {
    return {
      'product_id': productId,
      'barcode': barcode,
      'name': name?.toLowerCase(),
      'description': description?.toLowerCase(),
      'front_image_url': frontImageUrl,
      'back_image_url': backImageUrl,
      'category': CategoryModel(
        id: category?.id,
        category: category?.category,
      ).toJson(),
      'weight_per_unit': weightPerUnit,
      'unit': unit,
      'created': created,
      'updated': updated,
      'quantity': quantity,
      'location': LocationModel(
        id: location?.id,
        location: location?.location,
      ).toJson(),
      'expiry_date': expiryDate,
    };
  }

  Map<String, dynamic> newProductJson({
    required String? creatorId,
    required String? newSubmitStatus,
  }) {
    return {
      'creator_id': creatorId,
      'barcode': barcode,
      'name': name?.toLowerCase(),
      'description': description?.toLowerCase(),
      'front_image_url': frontImageUrl,
      'back_image_url': backImageUrl,
      'category': CategoryModel(
        id: category?.id,
        category: category?.category,
      ).toJson(),
      'weight_per_unit': weightPerUnit,
      'unit': unit,
      'created': created,
      'updated': updated,
      'quantity': quantity,
      'location': LocationModel(
        id: location?.id,
        location: location?.location,
      ).toJson(),
      'expiry_date': expiryDate,
      'submit_status': newSubmitStatus,
    };
  }
}
