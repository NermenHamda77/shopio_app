import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/api/api_services.dart';
import 'package:shopio_app/api/mapper/category/category_mapper.dart';
import 'package:shopio_app/api/model/category_brand/response/category_or_brand_dto.dart';
import 'package:shopio_app/core/exceptions/app_exceptions.dart';
import 'package:shopio_app/data/data_sources/category/remote/category_remote_data_source.dart';

import '../../../../data/data_sources/brand/remote/brand_remote_data_source.dart';
import '../../../../domain/entities/category_brand/response/category_or_brand.dart';

@Injectable(as: BrandRemoteDataSource)
class BrandRemoteDataSourceImpl implements BrandRemoteDataSource{
  final ApiServices _apiServices;

  BrandRemoteDataSourceImpl(this._apiServices);

  @override
  Future<List<CategoryOrBrand>?> getAllBrands() async {
    try{
      var response = await _apiServices.getAllBrands();
      var dataList = response.data?.map(
              (brandDto)=> brandDto.convertToCategoryOrBrand())
          .toList();
      print("___________CategoryList_______________");
      print(dataList);
      return dataList;

    }on DioException catch(e){
      String message = (e.error as AppExceptions).message;
      print("___________CategoryListError_______________");
      throw ServerException(message: message);
    }
  }
}