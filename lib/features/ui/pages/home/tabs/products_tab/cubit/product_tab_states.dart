import 'package:shopio_app/domain/entities/product/product.dart';

sealed class ProductTabStates {}
class ProductLoadingState extends ProductTabStates{}
class ProductSuccessState extends ProductTabStates{
  List<Product>? productsList;
  ProductSuccessState({required this.productsList});
}
class ProductErrorState extends ProductTabStates{
  String errorMessage;
  ProductErrorState({required this.errorMessage});
}