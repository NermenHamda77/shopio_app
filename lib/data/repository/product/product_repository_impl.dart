import 'package:injectable/injectable.dart';
import 'package:shopio_app/data/data_sources/product/remote/product_data_source.dart';
import 'package:shopio_app/domain/entities/product/product.dart';
import 'package:shopio_app/domain/repositoy/product/product_repository.dart';

@Injectable(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository{
  final ProductDataSource _productDataSource;
  ProductRepositoryImpl(this._productDataSource);

  @override
  Future<List<Product>?> getAllProducts() {
    return _productDataSource.getAllProducts();
  }

}