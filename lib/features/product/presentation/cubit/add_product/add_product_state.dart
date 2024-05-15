part of 'add_product_cubit.dart';

class AddProductState extends Equatable {
  final AddProductStep currentStep;
  final AddProductType type;
  final File? frontImage;
  final File? backImage;
  final GlobalKey<FormState> secondStepFormKey;
  final TextEditingController barcodeController;
  final CategoryModel? category;
  final TextEditingController categoryController;
  final TextEditingController productNameController;
  final TextEditingController productDescriptionController;
  final TextEditingController weightPerItemController;
  final TextEditingController weightUnitController;
  final GlobalKey<FormState> thirdStepFormKey;
  final TextEditingController quantityController;
  final LocationModel? location;
  final TextEditingController locationController;
  final DateTime? expiryDate;
  final TextEditingController expiryDateController;

  const AddProductState({
    required this.currentStep,
    required this.type,
    this.frontImage,
    this.backImage,
    this.category,
    required this.secondStepFormKey,
    required this.barcodeController,
    required this.categoryController,
    required this.productNameController,
    required this.productDescriptionController,
    required this.weightPerItemController,
    required this.weightUnitController,
    required this.thirdStepFormKey,
    this.location,
    required this.locationController,
    required this.quantityController,
    this.expiryDate,
    required this.expiryDateController,
  });

  AddProductState copyWith({
    AddProductStep? currentStep,
    AddProductType? type,
    File? frontImage,
    File? backImage,
    CategoryModel? category,
    LocationModel? location,
    DateTime? expiryDate,
  }) {
    return AddProductState(
      currentStep: currentStep ?? this.currentStep,
      type: type ?? this.type,
      frontImage: frontImage ?? this.frontImage,
      backImage: backImage ?? this.backImage,
      secondStepFormKey: secondStepFormKey,
      category: category ?? this.category,
      barcodeController: barcodeController,
      categoryController: categoryController,
      productNameController: productNameController,
      productDescriptionController: productDescriptionController,
      weightPerItemController: weightPerItemController,
      weightUnitController: weightUnitController,
      thirdStepFormKey: thirdStepFormKey,
      location: location ?? this.location,
      locationController: locationController,
      quantityController: quantityController,
      expiryDate: expiryDate ?? this.expiryDate,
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
        categoryController,
        productNameController,
        productDescriptionController,
        weightPerItemController,
        weightUnitController,
        location,
        locationController,
        quantityController,
        expiryDate,
        expiryDateController,
      ];
}
