import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String? id;
  final String? barcode;
  final String? name;
  final String? description;
  final String? frontImageUrl;
  final String? backImageUrl;

  const ProductEntity({
    this.id,
    this.barcode,
    this.name,
    this.description,
    this.frontImageUrl,
    this.backImageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        barcode,
        name,
        description,
        frontImageUrl,
        backImageUrl,
      ];
}
