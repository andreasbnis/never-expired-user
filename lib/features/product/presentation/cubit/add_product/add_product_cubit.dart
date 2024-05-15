import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:expiring_products_user/shared/extensions/date_time_parsing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/add_product_step_parsing.dart';
import '../../../../../shared/extensions/add_product_type_parsing.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/location_model.dart';
import '../../../data/models/product_model.dart';
import '../../../domain/usecases/add_product_usecase.dart';
import '../../../domain/usecases/submit_new_product_usecase.dart';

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
            barcodeController: TextEditingController(),
            categoryController: TextEditingController(),
            productNameController: TextEditingController(),
            productDescriptionController: TextEditingController(),
            weightPerItemController: TextEditingController(),
            weightUnitController: TextEditingController(),
            thirdStepFormKey: GlobalKey<FormState>(),
            locationController: TextEditingController(),
            quantityController: TextEditingController(),
            expiryDateController: TextEditingController(),
          ),
        );

  void init({
    required AddProductType type,
    required ProductModel? product,
  }) {
    switch (type) {
      case AddProductType.add:
        if (product != null) {
          // set initial value text controller
          state.barcodeController.text = product.barcode ?? '';
          state.productNameController.text = product.name ?? '';
          state.productDescriptionController.text = product.description ?? '';
          state.weightPerItemController.text = product.weightPerUnit.toString();
          state.weightUnitController.text = product.unit ?? '';
          state.quantityController.text = product.quantity.toString();
          state.expiryDateController.text =
              product.expiryDate?.toDate.toString() ?? '';

          emit(state.copyWith(
            type: type,
            currentStep:
                AddProductStep.third, // set to quantity and expiration date
            backImage: product.backImageUrl != null
                ? File.fromUri(Uri.parse(product.backImageUrl!))
                : null,
            frontImage: product.frontImageUrl != null
                ? File.fromUri(Uri.parse(product.frontImageUrl!))
                : null,
            category: CategoryModel(
              id: product.category?.id,
              category: product.category?.category,
            ),
          ));
        } else {
          emit(state.copyWith(
            type: type,
            currentStep: AddProductStep.first,
          ));
        }

        break;
      case AddProductType.submitNew:
        if (product != null) {
          // set initial value text controller
          state.barcodeController.text = product.barcode ?? '';
        }

        emit(state.copyWith(
          type: type,
          currentStep: AddProductStep.first,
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
    state.categoryController.text = category.category ?? '';

    emit(state.copyWith(
      category: category,
    ));
  }

  void setLocation({
    required LocationModel location,
  }) {
    state.locationController.text = location.location ?? '';

    emit(state.copyWith(
      location: location,
    ));
  }

  void setExpiryDate({
    required DateTime date,
  }) {
    state.expiryDateController.text = date.toDateApi;

    emit(state.copyWith(
      expiryDate: date,
    ));
  }

  Future<void> submitProduct() async {
    try {
      final product = ProductModel(
        barcode: state.barcodeController.text,
        name: state.productNameController.text,
        description: state.productDescriptionController.text,
        weightPerUnit: double.tryParse(state.weightPerItemController.text),
        unit: state.weightUnitController.text,
        quantity: double.tryParse(state.quantityController.text),
        expiryDate: Timestamp.fromDate(
          DateTime.parse(state.expiryDateController.text),
        ),
        category: state.category,
        location: state.location,
        created: Timestamp.now(),
        updated: Timestamp.now(),
      );

      await submitNewProductUseCase(SubmitNewProductParams(
        product: product,
        frontImage: state.frontImage,
        backImage: state.backImage,
      ));
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<void> close() {
    // clear all text editing controller
    state.barcodeController.dispose();
    state.categoryController.dispose();
    state.productNameController.dispose();
    state.productDescriptionController.dispose();
    state.weightPerItemController.dispose();
    state.weightUnitController.dispose();
    state.locationController.dispose();
    state.quantityController.dispose();
    state.expiryDateController.dispose();

    return super.close();
  }
}
