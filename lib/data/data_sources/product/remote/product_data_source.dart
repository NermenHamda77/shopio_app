import 'package:shopio_app/domain/entities/product/product.dart';

abstract class ProductDataSource {
  Future<List<Product>?> getAllProducts();
}