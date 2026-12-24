import 'package:shopio_app/api/model/category_brand/response/category_or_brand_dto.dart';
import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';

extension CategoryOrBrandMapper on CategoryOrBrandDto {
  CategoryOrBrand convertToCategoryOrBrand() {
    return CategoryOrBrand(
      name: name,
      image: image,
      createdAt: createdAt,
      Id: Id,
      slug: slug,
      updatedAt: updatedAt
    );
  }
}
