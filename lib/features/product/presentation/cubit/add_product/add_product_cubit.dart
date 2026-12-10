import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/add_product_step_parsing.dart';
import '../../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/location_model.dart';
import '../../../data/models/product_model.dart';
import '../../../domain/usecases/add_product_usecase.dart';
import '../../../domain/usecases/submit_new_product_usecase.dart';
import '../../../domain/umkm_permit.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  final AddProductUseCase addProductUseCase;
  final SubmitNewProductUseCase submitNewProductUseCase;

  AddProductCubit({
    required this.addProductUseCase,
    required this.submitNewProductUseCase,
  }) : super(
          AddProductState(
            currentStep: AddProductStep.first,
            type: AddProductType.add,
            secondStepFormKey: GlobalKey<FormState>(),
            barcode: "",
            productName: "",
            productDescription: "",
            weightPerUnit: "",
            weightUnit: "",
            thirdStepFormKey: GlobalKey<FormState>(),
            quantity: "",
          ),
        );

  void init({
    required AddProductType type,
    required ProductModel? product,
  }) {
    final barcode = product?.barcode;

    switch (type) {
      case AddProductType.add:
        if (product != null) {
          // set initial value
          emit(state.copyWith(
            type: type,
            currentStep:
                AddProductStep.third, // set to quantity and expiration date
            barcode: barcode,
            networkFrontImageUrl: product.frontImageUrl,
            networkBackImageUrl: product.backImageUrl,
            category: CategoryModel(
              id: product.category?.id,
              category: product.category?.category,
            ),
            productDescription: product.description ?? "",
            productName: product.name ?? "",
            weightPerUnit: (product.weightPerUnit ?? 0).toString(),
            weightUnit: product.unit.toString(),
          ));
        } else {
          emit(state.copyWith(
            type: type,
            currentStep: AddProductStep.first,
            barcode: barcode,
          ));
        }

        break;
      case AddProductType.submitNew:
        emit(state.copyWith(
          type: type,
          currentStep: AddProductStep.first,
          barcode: barcode,
          permitType: '',
          permitNumber: '',
          selfMade: false,
        ));

        break;
    }
  }

  void onNextStep({
    required AddProductStep? step,
  }) {
    if (step != null) {
      emit(state.copyWith(
        currentStep: step,
      ));
    }
  }

  void onBackStep({
    required AddProductStep? step,
  }) {
    if (step != null) {
      emit(state.copyWith(
        currentStep: step,
      ));
    }
  }

  void setFrontPhoto({
    required File? photo,
  }) {
    emit(state.copyWith(
      frontImage: photo,
    ));
  }

  void setBackPhoto({
    required File? photo,
  }) {
    emit(state.copyWith(
      backImage: photo,
    ));
  }

  void setCategory({
    required CategoryModel category,
  }) {
    emit(state.copyWith(
      category: category,
    ));
  }

  void setProductName({
    required String name,
  }) {
    emit(state.copyWith(
      productName: name,
    ));
  }

  void setProductDescription({
    required String description,
  }) {
    emit(state.copyWith(
      productDescription: description,
    ));
  }

  void setWeightPerItem({
    required String weight,
  }) {
    emit(state.copyWith(
      weightPerUnit: weight,
    ));
  }

  void setWeightUnit({
    required String unit,
  }) {
    emit(state.copyWith(
      weightUnit: unit,
    ));
  }

  // Legalitas produk UMKM
  void setPermitType(String type) {
    emit(state.copyWith(
      permitType: type,
      permitNumber: type == UmkmPermit.none ? '' : null,
    ));
  }

  void setPermitNumber(String number) {
    emit(state.copyWith(permitNumber: number));
  }

  void setSelfMade(bool value) {
    emit(state.copyWith(selfMade: value));
  }

  void setLocation({
    required LocationModel location,
  }) {
    emit(state.copyWith(
      location: location,
    ));
  }

  void setQuantity({
    required String quantity,
  }) {
    emit(state.copyWith(
      quantity: quantity,
    ));
  }

  void setPurchasePrice({
    required String purchasePrice,
  }) {
    emit(state.copyWith(
      purchasePrice: purchasePrice,
    ));
  }

  void setExpiryDate({
    required DateTime date,
  }) {
    emit(state.copyWith(
      expiryDate: date,
    ));
  }

  Future<void> submitProduct() async {
    try {
      switch (state.type) {
        case AddProductType.add:
          final product = ProductModel(
            barcode: state.barcode,
            name: state.productName,
            description: state.productDescription.isEmpty
                ? null
                : state.productDescription,
            frontImageUrl: state.networkFrontImageUrl,
            backImageUrl: state.networkBackImageUrl,
            weightPerUnit: double.tryParse(state.weightPerUnit),
            unit: state.weightUnit.isEmpty ? null : state.weightUnit,
            quantity: double.tryParse(state.quantity),
            purchasePrice: double.tryParse(
              state.purchasePrice.replaceAll('.', '').replaceAll(',', ''),
            ),
            expiryDate: Timestamp.fromDate(state.expiryDate!),
            category: state.category,
            location: state.location,
            created: Timestamp.now(),
            updated: Timestamp.now(),
          );

          await addProductUseCase(AddProductParams(
            product: product,
          ));

          break;
        case AddProductType.submitNew:
          final product = ProductModel(
            barcode: state.barcode,
            name: state.productName,
            description: state.productDescription.isEmpty
                ? null
                : state.productDescription,
            weightPerUnit: double.tryParse(state.weightPerUnit),
            unit: state.weightUnit.isEmpty ? null : state.weightUnit,
            quantity: double.tryParse(state.quantity),
            expiryDate: Timestamp.fromDate(state.expiryDate!),
            category: state.category,
            location: state.location,
            created: Timestamp.now(),
            updated: Timestamp.now(),
          );

          await submitNewProductUseCase(SubmitNewProductParams(
            product: product,
            extra: UmkmPermit.submissionFields(
              permitType: state.permitType,
              permitNumber: state.permitNumber,
              selfMade: state.selfMade,
            ),
            frontImage: state.frontImage,
            backImage: state.backImage,
          ));

          break;
      }
    } catch (_) {
      rethrow;
    }
  }
}
