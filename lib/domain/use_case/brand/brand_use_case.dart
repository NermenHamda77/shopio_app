import 'package:injectable/injectable.dart';
import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';
import 'package:shopio_app/domain/repositoy/brand/brand_repository.dart';
@injectable
class BrandUseCase {
  final BrandRepository _brandRepository;
  BrandUseCase(this._brandRepository);
  Future<List<CategoryOrBrand>?> getAllBrands(){
    return _brandRepository.getAllBrands();
  }
}