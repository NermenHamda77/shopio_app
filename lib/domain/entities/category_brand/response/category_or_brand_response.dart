import '../../common/meta_data.dart';
import 'category_or_brand.dart';

class CategoryOrBrandResponse {
  final int? results;
  final Metadata? metadata;
  final List<CategoryOrBrand>? data;

  CategoryOrBrandResponse ({
    this.results,
    this.metadata,
    this.data,
  });


}


