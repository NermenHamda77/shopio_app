import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/api/api_services.dart';
import 'package:shopio_app/api/mapper/product/product_mapper.dart';
import 'package:shopio_app/core/exceptions/app_exceptions.dart';
import 'package:shopio_app/data/data_sources/product/remote/product_data_source.dart';
import 'package:shopio_app/domain/entities/product/product.dart';

@Injectable(as: ProductDataSource)
class ProductDataSourceImpl implements ProductDataSource{
  final ApiServices _apiServices;
  ProductDataSourceImpl(this._apiServices);
  @override
  Future<List<Product>?> getAllProducts() async{
    try{
      var response = await _apiServices.getAllProducts();

      return response.data?.map((productDto)=>productDto.convertToProduct()).toList();
    }on DioException catch(e){
      String message = (e.error as AppExceptions).message;
      throw ServerException(message: message);
    }

  }

}