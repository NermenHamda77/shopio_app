import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/data/data_sources/category/remote/category_remote_data_source.dart';
import 'package:shopio_app/domain/repositoy/category/category_repository.dart';

import '../../../core/exceptions/app_exceptions.dart';
import '../../../domain/entities/category_brand/response/category_or_brand.dart';

@Injectable(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository{
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<CategoryOrBrand>?> getAllCategories() {
    try{
      return _remoteDataSource.getAllCategories();
    }on DioException catch(e){
      String message = (e.error as AppExceptions).message;
      throw ServerException(message: message);
    }
  }
}