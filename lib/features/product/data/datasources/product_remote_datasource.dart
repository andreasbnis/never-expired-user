import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../../core/observers/logger.dart';
import '../../../../core/utils/image_compress_info.dart';
import '../../../../shared/extensions/product_sort_parsing.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  });
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
  });
  Future<void> deleteMyProduct({
    required ProductModel product,
  });
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  });
  Future<void> addProduct({
    required ProductModel product,
  });
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
  });
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  });
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  final FirebaseStorage firebaseStorage;
  final ImageCompressInfo imageCompressInfo;

  ProductRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
    required this.firebaseStorage,
    required this.imageCompressInfo,
  });

  @override
  Future<List<ProductModel>> getMyProducts({
    required int limit,
    String? startFromId,
    String? barcode,
    String? name,
    String? categoryId,
    String? locationId,
    ProductSort? sort,
  }) async {
    try {
      Logger.info(
          'getMyProducts params: limit $limit, startFromId $startFromId, barcode $barcode, name $name, categoryId $categoryId, locationId $locationId, sort $sort');

      final user = firebaseAuth.currentUser;
      final userDocument = firebaseFirestore.collection('users').doc(user?.uid);
      final userProductsCollection = userDocument.collection('products');

      // QUERY START
      Query<Map<String, dynamic>> query;

      // add limit
      query = userProductsCollection.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await userProductsCollection.doc(startFromId).get();
        Logger.success('getMyProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if barcode is not null, filter by barcode
      if (barcode != null) {
        query = query.where('barcode', isEqualTo: barcode);
      }

      // if name is not null, filter by name
      if (name != null) {
        // add start name filter
        query = query.where('name', isGreaterThanOrEqualTo: name);
      }

      // if categoryId is not null, filter by categoryId
      if (categoryId != null) {
        query = query.where('category.id', isEqualTo: categoryId);
      }

      // if locationId is not null, filter by locationId
      if (locationId != null) {
        query = query.where('location.id', isEqualTo: locationId);
      }

      // sort
      if (sort != null) {
        switch (sort) {
          case ProductSort.nameAsc:
            query = query.orderBy('name');
            break;
          case ProductSort.nameDesc:
            query = query.orderBy('name', descending: true);
            break;
          case ProductSort.quantityAsc:
            query = query.orderBy('quantity');
            break;
          case ProductSort.quantityDesc:
            query = query.orderBy('quantity', descending: true);
            break;
          case ProductSort.latestUpdated:
            query = query.orderBy('updated', descending: true);
            break;
          case ProductSort.expiryDateAsc:
            query = query.orderBy('expiry_date');
            break;
          case ProductSort.expiryDateDesc:
            query = query.orderBy('expiry_date', descending: true);
            break;
        }
      }

      Logger.info('getMyProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getMyProducts products $products');

      return products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getMyProducts error $error');

      rethrow;
    }
  }

  @override
  Future<void> updateMyProductQuantity({
    required ProductModel product,
    required int newQuantity,
  }) async {
    try {
      Logger.info(
          'updateMyProductQuantity params: product $product, newQuantity $newQuantity');

      final user = firebaseAuth.currentUser;
      final userDocument = firebaseFirestore.collection('users').doc(user?.uid);
      final userProductsCollection = userDocument.collection('products');
      final productDocument = userProductsCollection.doc(product.id);

      // update product
      await productDocument.update({
        'quantity': newQuantity.toDouble(),
        'updated': FieldValue.serverTimestamp(),
      });

      Logger.success('updateMyProductQuantity');
    } catch (error) {
      Logger.error('updateMyProductQuantity error $error');

      rethrow;
    }
  }

  @override
  Future<void> deleteMyProduct({
    required ProductModel product,
  }) async {
    try {
      Logger.info('deleteMyProduct params: product $product');

      final user = firebaseAuth.currentUser;
      final userDocument = firebaseFirestore.collection('users').doc(user?.uid);
      final userProductsCollection = userDocument.collection('products');
      final productDocument = userProductsCollection.doc(product.id);

      // delete product
      await productDocument.delete();

      Logger.success('deleteMyProduct');
    } catch (error) {
      Logger.error('deleteMyProduct error $error');

      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getGlobalProducts({
    required int limit,
    String? startFromId,
    String? barcode,
  }) async {
    try {
      Logger.info(
          'getGlobalProducts params: limit $limit, startFromId $startFromId, barcode $barcode');

      final globalProductsCollection =
          firebaseFirestore.collection('global_products');

      // QUERY START
      Query<Map<String, dynamic>> query;

      // add limit
      query = globalProductsCollection.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await globalProductsCollection.doc(startFromId).get();
        Logger.success(
            'getGlobalProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if barcode is not null, filter by barcode
      if (barcode != null) {
        query = query.where('barcode', isEqualTo: barcode);
      }
      Logger.info('getGlobalProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getGlobalProducts products $products');

      return products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
          productId: doc
              .id, // productId is the same as document id for global products
        );
      }).toList();
    } catch (error) {
      Logger.error('getGlobalProducts error $error');

      rethrow;
    }
  }

  @override
  Future<void> addProduct({
    required ProductModel product,
  }) async {
    try {
      Logger.info('addProduct product $product');

      final user = firebaseAuth.currentUser;
      final userDocument = firebaseFirestore.collection('users').doc(user?.uid);
      final userProductsCollection = userDocument.collection('products');

      // add product
      final result = await userProductsCollection.add(
        product.addProductJson(),
      );
      Logger.success('addProduct result $result');
    } catch (error) {
      Logger.error('addProduct error $error');

      rethrow;
    }
  }

  @override
  Future<void> submitNewProduct({
    required ProductModel product,
    required File? frontImage,
    required File? backImage,
  }) async {
    try {
      Logger.info('submitNewProduct product $product');

      final user = firebaseAuth.currentUser;
      final newProductsCollection =
          firebaseFirestore.collection('new_products');

      // submit new product
      final resultSubmitProduct = await newProductsCollection.add(
        product.newProductJson(
          creatorId: user?.uid, // for user who submit new product
          newSubmitStatus: 'pending', // add submit status
        ),
      );
      Logger.success(
          'submitNewProduct resultSubmitProduct $resultSubmitProduct');

      // upload photo to storage
      String? frontImageUrl;
      String? backImageUrl;
      if (frontImage != null) {
        frontImageUrl = await uploadImage(
          path: 'products/${resultSubmitProduct.id}',
          fileName: 'front',
          image: frontImage,
        );
      }
      Logger.success('submitNewProduct frontImageUrl $frontImageUrl');

      if (backImage != null) {
        backImageUrl = await uploadImage(
          path: 'products/${resultSubmitProduct.id}',
          fileName: 'back',
          image: backImage,
        );
      }
      Logger.success('submitNewProduct backImageUrl $backImageUrl');

      // update product with image url
      await resultSubmitProduct.update({
        'front_image_url': frontImageUrl,
        'back_image_url': backImageUrl,
      });
      Logger.success('submitNewProduct');
    } catch (error) {
      Logger.error('submitNewProduct error $error');

      // TODO: If error upload image, delete created product

      rethrow;
    }
  }

  Future<String> uploadImage({
    required String path,
    required String fileName,
    required File image,
  }) async {
    try {
      Logger.info('uploadImage path $path, fileName $fileName, image $image');

      // compress image
      final compressedImage = await imageCompressInfo.compressImage(
        file: image,
      );

      final ref = firebaseStorage.ref().child(path).child(fileName);
      final uploadTask = ref.putFile(
        compressedImage,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // upload image
      final snapshot = await uploadTask.whenComplete(() => null);
      final downloadUrl = await snapshot.ref.getDownloadURL();
      Logger.success('uploadImage downloadUrl $downloadUrl');

      return downloadUrl;
    } catch (error) {
      Logger.error('uploadImage error $error');

      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getSubmittedNewProducts({
    required int limit,
    String? startFromId,
    String? status,
  }) async {
    try {
      Logger.info(
          'getSubmittedNewProducts params: limit $limit, startFromId $startFromId, status $status');

      final newProductsCollection =
          firebaseFirestore.collection('new_products');

      final userId = firebaseAuth.currentUser?.uid;

      // QUERY START
      Query<Map<String, dynamic>> query;

      // filter by creator id
      query = newProductsCollection.where('creator_id', isEqualTo: userId);

      // add limit
      query = query.limit(limit);

      // if startFromId is not null, start after the document
      if (startFromId != null) {
        final startFromDocument =
            await newProductsCollection.doc(startFromId).get();
        Logger.success(
            'getSubmittedNewProducts startFromDocument $startFromDocument');

        query = query.startAfterDocument(startFromDocument);
      }

      // if status is not null, filter by status
      if (status != null) {
        query = query.where('status', isEqualTo: status);
      }
      Logger.info('getSubmittedNewProducts query $query');
      // QUERY END

      // get products
      final products = await query.get();
      Logger.success('getSubmittedNewProducts products $products');

      return products.docs.map((doc) {
        return ProductModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getSubmittedNewProducts error $error');

      rethrow;
    }
  }
}
