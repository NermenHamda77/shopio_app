import 'package:shopio_app/domain/entities/product/product.dart';

abstract class ProductRepository {
  Future<List<Product>?> getAllProducts();
}