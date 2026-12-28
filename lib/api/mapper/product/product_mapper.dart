import 'package:shopio_app/api/mapper/category/category_mapper.dart';
import 'package:shopio_app/api/mapper/product/sub_category_mapper.dart';
import 'package:shopio_app/api/model/product/product_dto.dart';
import 'package:shopio_app/domain/entities/product/product.dart';

extension ProductMapper on ProductDto{
  Product convertToProduct(){
    return Product(
      Id: Id,
      updatedAt: updatedAt,
      slug: slug,
      createdAt: createdAt,
      images: images,
      title: title,
      id: id,
      brand: brand?.convertToCategoryOrBrand(),
      category: category?.convertToCategoryOrBrand(),
      description: description,
      imageCover: imageCover,
      price: price,
      quantity: quantity,
      ratingsAverage: ratingsAverage,
      ratingsQuantity: ratingsQuantity,
      sold: sold,
      subcategory: subcategory?.map((subcategoryDto)=>subcategoryDto.convertToSubCaegory()).toList(),
    );
  }
}