import '../../../../core/errors/exception.dart';
import '../../../../core/networks/network_info.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_datasource.dart';
import '../models/category_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final NetworkInfo networkInfo;
  final CategoryRemoteDataSource categoryRemoteDataSource;

  const CategoryRepositoryImpl({
    required this.networkInfo,
    required this.categoryRemoteDataSource,
  });

  @override
  Future<List<CategoryModel>> getCategories() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await categoryRemoteDataSource.getCategories();

        return result;
      } catch (error) {
        throw ServerException(
          code: error,
        );
      }
    } else {
      throw const NetworkException();
    }
  }
}
