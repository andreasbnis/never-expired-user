import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    super.id,
    super.barcode,
    super.name,
    super.description,
    super.frontImageUrl,
    super.backImageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      barcode: json['barcode'],
      name: json['name'],
      description: json['description'],
      frontImageUrl: json['front_image_url'],
      backImageUrl: json['back_image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'barcode': barcode,
      'name': name,
      'description': description,
      'front_image_url': frontImageUrl,
      'back_image_url': backImageUrl,
    };
  }
}
