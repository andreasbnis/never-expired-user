import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../shared/extensions/dynamic_parsing.dart';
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
    super.batchCode,
    super.initialQuantity,
    super.purchasePrice,
    super.submitStatus,
    super.recall,
  });

  factory ProductModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
    String? productId,
  }) {
    return ProductModel(
      id: json['id'] ?? id,
      productId: json['product_id'] ?? productId,
      barcode: json['barcode'],
      // display_name: nama persis seperti diketik (untuk tampilan);
      // name: huruf kecil (untuk pencarian).
      name: json['display_name'] ?? json['name'],
      description: json['display_description'] ?? json['description'],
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
      batchCode: json['batch_code'],
      initialQuantity: DynamicParsing(json['initial_quantity']).dynamicToDouble,
      purchasePrice: DynamicParsing(json['purchase_price']).dynamicToDouble,
      submitStatus: json['submit_status'],
      recall: json['recall'] is Map
          ? Map<String, dynamic>.from(json['recall'])
          : null,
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
    String? batchCode,
    double? initialQuantity,
    double? purchasePrice,
    String? submitStatus,
    Map<String, dynamic>? recall,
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
      batchCode: batchCode ?? this.batchCode,
      initialQuantity: initialQuantity ?? this.initialQuantity,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      submitStatus: submitStatus ?? this.submitStatus,
      recall: recall ?? this.recall,
    );
  }

  Map<String, dynamic> addProductJson() {
    return {
      'product_id': productId,
      'barcode': barcode,
      'name': name?.toLowerCase(),
      'description': description?.toLowerCase(),
      'display_name': name?.trim(),
      'display_description': description?.trim(),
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
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      // produk yang sedang di-recall: batch baru ikut ditandai
      if (recall != null) 'recall': recall,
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
      'display_name': name?.trim(),
      'display_description': description?.trim(),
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
