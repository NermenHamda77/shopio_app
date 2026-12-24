import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/api/api_services.dart';
import 'package:shopio_app/api/mapper/category/category_mapper.dart';
import 'package:shopio_app/core/exceptions/app_exceptions.dart';
import 'package:shopio_app/data/data_sources/category/remote/category_remote_data_source.dart';

import '../../../../domain/entities/category_brand/response/category_or_brand.dart';

@Injectable(as: CategoryRemoteDataSource)
class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource{
  final ApiServices _apiServices;

  CategoryRemoteDataSourceImpl(this._apiServices);

  @override
  Future<List<CategoryOrBrand>?> getAllCategories() async {
    try{
      var response = await _apiServices.getAllCategories();
      return response.data?.map(
              (categoryDto)=> categoryDto.convertToCategoryOrBrand())
          .toList();

    }on DioException catch(e){
      String message = (e.error as AppExceptions).message;
      throw ServerException(message: message);
    }
  }
}