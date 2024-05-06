import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String? barcode;
  final String? name;
  final String? description;

  const ProductEntity({
    required this.barcode,
    required this.name,
    required this.description,
  });

  @override
  List<Object?> get props => [
        barcode,
        name,
        description,
      ];
}
