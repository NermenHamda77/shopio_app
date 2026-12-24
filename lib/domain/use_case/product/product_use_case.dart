import 'package:injectable/injectable.dart';
import 'package:shopio_app/domain/entities/product/product.dart';
import 'package:shopio_app/domain/repositoy/product/product_repository.dart';
@injectable
class ProductUseCase {
  final ProductRepository _productRepository;
  ProductUseCase(this._productRepository);
  Future<List<Product>?> getAllProducts() {
    return _productRepository.getAllProducts();
  }
}