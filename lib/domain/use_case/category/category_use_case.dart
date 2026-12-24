import 'package:injectable/injectable.dart';
import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';
import 'package:shopio_app/domain/repositoy/category/category_repository.dart';
@injectable
class CategoryUseCase {
  final CategoryRepository _categoryRepository;

  CategoryUseCase(this._categoryRepository);
  Future<List<CategoryOrBrand>?> getAllCategories(){
    return _categoryRepository.getAllCategories();
  }
}