import '../../../../core/usecases/usecase.dart';
import '../../data/models/category_model.dart';
import '../repositories/category_repository.dart';

class GetCategoriesUseCase extends UseCase<List<CategoryModel>, NoParams> {
  final CategoryRepository categoryRepository;

  GetCategoriesUseCase({
    required this.categoryRepository,
  });

  @override
  Future<List<CategoryModel>> call(NoParams params) async {
    return await categoryRepository.getCategories();
  }
}
