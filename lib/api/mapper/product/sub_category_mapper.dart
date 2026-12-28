import 'package:shopio_app/api/model/product/sub_category_dto.dart';
import 'package:shopio_app/domain/entities/product/sub_category.dart';

extension SubCategoryMapper on SubcategoryDto{
  Subcategory convertToSubCaegory(){
    return Subcategory(
      category: category,
      id: id,
      slug: slug,
      name: name
    );
  }
}