import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/observers/logger.dart';
import '../models/category_model.dart';

abstract class CategoryRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
}

class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;

  CategoryRemoteDataSourceImpl({
    required this.firebaseFirestore,
  });

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      Logger.info('getCategories');

      final productCategoryCollection =
          firebaseFirestore.collection('product_category');

      final categories = await productCategoryCollection.get();
      Logger.success('getCategories categories: $categories');

      return categories.docs.map((doc) {
        return CategoryModel.fromJson(
          doc.data(),
          id: doc.id,
        );
      }).toList();
    } catch (error) {
      Logger.error('getCategories error: $error');

      rethrow;
    }
  }
}
