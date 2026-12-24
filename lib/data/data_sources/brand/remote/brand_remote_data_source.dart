import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';

abstract class BrandRemoteDataSource {
  Future<List<CategoryOrBrand>?> getAllBrands();
}