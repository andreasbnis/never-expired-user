part of 'add_product_cubit.dart';

class AddProductState extends Equatable {
  final AddProductStep currentStep;
  final AddProductType type;
  final File? frontImage;
  final String? networkFrontImageUrl;
  final File? backImage;
  final String? networkBackImageUrl;
  final GlobalKey<FormState> secondStepFormKey;
  final String barcode;
  final CategoryModel? category;
  final String productName;
  final String productDescription;
  final String weightPerUnit;
  final String weightUnit;
  final GlobalKey<FormState> thirdStepFormKey;
  final String quantity;
  final String purchasePrice;
  final LocationModel? location;
  final DateTime? expiryDate;
  final String permitType;
  final String permitNumber;
  final bool selfMade;

  const AddProductState({
    required this.currentStep,
    required this.type,
    this.frontImage,
    this.networkFrontImageUrl,
    this.backImage,
    this.networkBackImageUrl,
    required this.secondStepFormKey,
    required this.barcode,
    this.category,
    required this.productName,
    required this.productDescription,
    required this.weightPerUnit,
    required this.weightUnit,
    required this.thirdStepFormKey,
    this.location,
    required this.quantity,
    this.purchasePrice = '',
    this.expiryDate,
    this.permitType = '',
    this.permitNumber = '',
    this.selfMade = false,
  });

  AddProductState copyWith({
    AddProductStep? currentStep,
    AddProductType? type,
    File? frontImage,
    String? networkFrontImageUrl,
    File? backImage,
    String? networkBackImageUrl,
    String? barcode,
    CategoryModel? category,
    String? productName,
    String? productDescription,
    String? weightPerUnit,
    String? weightUnit,
    LocationModel? location,
    String? quantity,
    String? purchasePrice,
    DateTime? expiryDate,
    String? permitType,
    String? permitNumber,
    bool? selfMade,
  }) {
    return AddProductState(
      currentStep: currentStep ?? this.currentStep,
      type: type ?? this.type,
      frontImage: frontImage ?? this.frontImage,
      networkFrontImageUrl: networkFrontImageUrl ?? this.networkFrontImageUrl,
      backImage: backImage ?? this.backImage,
      networkBackImageUrl: networkBackImageUrl ?? this.networkBackImageUrl,
      secondStepFormKey: secondStepFormKey,
      barcode: barcode ?? this.barcode,
      category: category ?? this.category,
      productName: productName ?? this.productName,
      productDescription: productDescription ?? this.productDescription,
      weightPerUnit: weightPerUnit ?? this.weightPerUnit,
      weightUnit: weightUnit ?? this.weightUnit,
      thirdStepFormKey: thirdStepFormKey,
      location: location ?? this.location,
      quantity: quantity ?? this.quantity,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      expiryDate: expiryDate ?? this.expiryDate,
      permitType: permitType ?? this.permitType,
      permitNumber: permitNumber ?? this.permitNumber,
      selfMade: selfMade ?? this.selfMade,
    );
  }

  @override
  List<Object?> get props => [
        currentStep,
        type,
        frontImage,
        backImage,
        secondStepFormKey,
        barcode,
        category,
        productName,
        productDescription,
        weightPerUnit,
        weightUnit,
        thirdStepFormKey,
        location,
        quantity,
        purchasePrice,
        expiryDate,
        permitType,
        permitNumber,
        selfMade,
      ];
}
