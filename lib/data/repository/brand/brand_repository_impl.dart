import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/core/exceptions/app_exceptions.dart';
import 'package:shopio_app/data/data_sources/brand/remote/brand_remote_data_source.dart';
import 'package:shopio_app/data/data_sources/category/remote/category_remote_data_source.dart';
import 'package:shopio_app/domain/repositoy/brand/brand_repository.dart';
import 'package:shopio_app/domain/repositoy/category/category_repository.dart';

import '../../../domain/entities/category_brand/response/category_or_brand.dart';

@Injectable(as: BrandRepository)
class BrandRepositoryImpl implements BrandRepository{
  final BrandRemoteDataSource _remoteDataSource;

  BrandRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<CategoryOrBrand>?> getAllBrands() {
    try{
      return _remoteDataSource.getAllBrands();
    }on DioException catch(e){
      String message = (e.error as AppExceptions).message;
      throw ServerException(message: message);
    }
  }
}