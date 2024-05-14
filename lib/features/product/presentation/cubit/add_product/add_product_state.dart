part of 'add_product_cubit.dart';

class AddProductState extends Equatable {
  final AddProductStep currentStep;
  final AddProductType type;
  final File? frontImage;
  final File? backImage;
  final TextEditingController barcodeController;
  final CategoryModel? category;
  final TextEditingController categoryController;
  final TextEditingController productNameController;
  final TextEditingController productDescriptionController;
  final TextEditingController weightPerItemController;
  final TextEditingController weightUnitController;
  final TextEditingController quantityController;
  final TextEditingController expiryDateController;

  const AddProductState({
    required this.currentStep,
    required this.type,
    this.frontImage,
    this.backImage,
    this.category,
    required this.barcodeController,
    required this.categoryController,
    required this.productNameController,
    required this.productDescriptionController,
    required this.weightPerItemController,
    required this.weightUnitController,
    required this.quantityController,
    required this.expiryDateController,
  });

  AddProductState copyWith({
    AddProductStep? currentStep,
    AddProductType? type,
    File? frontImage,
    File? backImage,
    CategoryModel? category,
  }) {
    return AddProductState(
      currentStep: currentStep ?? this.currentStep,
      type: type ?? this.type,
      frontImage: frontImage ?? this.frontImage,
      backImage: backImage ?? this.backImage,
      category: category ?? this.category,
      barcodeController: barcodeController,
      categoryController: categoryController,
      productNameController: productNameController,
      productDescriptionController: productDescriptionController,
      weightPerItemController: weightPerItemController,
      weightUnitController: weightUnitController,
      quantityController: quantityController,
      expiryDateController: expiryDateController,
    );
  }

  @override
  List<Object?> get props => [
        currentStep,
        type,
        frontImage,
        backImage,
        barcodeController,
        category,
        productNameController,
        productDescriptionController,
        weightPerItemController,
        weightUnitController,
        quantityController,
        expiryDateController,
      ];
}
