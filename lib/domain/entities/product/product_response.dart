import 'package:shopio_app/domain/entities/common/meta_data.dart';
import 'package:shopio_app/domain/entities/product/product.dart';

class ProductResponse {
  final int? results;
  final Metadata? metadata;
  final List<Product>? data;

  ProductResponse ({
    this.results,
    this.metadata,
    this.data,
  });


}
