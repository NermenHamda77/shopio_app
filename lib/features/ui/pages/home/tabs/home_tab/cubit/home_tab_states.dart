import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';

sealed class HomeTabStates{}
class HomeTabInitialState extends HomeTabStates{}
class CategoryLoadingState extends HomeTabStates{}
class CategoryErrorState extends HomeTabStates{
  String errorMessage;
  CategoryErrorState({required this.errorMessage});
}
class CategorySuccessState extends HomeTabStates{
  List<CategoryOrBrand>? categoryList;
  CategorySuccessState({required this.categoryList});
}
class BrandLoadingState extends HomeTabStates{}
class BrandErrorState extends HomeTabStates{
  String errorMessage;
  BrandErrorState({required this.errorMessage});
}
class BrandSuccessState extends HomeTabStates{
  List<CategoryOrBrand>? brandList;
  BrandSuccessState({required this.brandList});
}