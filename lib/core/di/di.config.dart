// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../api/api_services.dart' as _i394;
import '../../api/data_sources/auth/remote/auth_remote_data_source_impl.dart'
    as _i420;
import '../../api/data_sources/brand/remote/brand_remote_data_source_impl.dart'
    as _i575;
import '../../api/data_sources/category/remote/category_remote_data_source_impl.dart'
    as _i898;
import '../../api/data_sources/product/remote/product_data_source_impl.dart'
    as _i483;
import '../../api/dio/get_it_module.dart' as _i814;
import '../../data/data_sources/auth/remote/auth_remote_data_source.dart'
    as _i817;
import '../../data/data_sources/brand/remote/brand_remote_data_source.dart'
    as _i985;
import '../../data/data_sources/category/remote/category_remote_data_source.dart'
    as _i363;
import '../../data/data_sources/product/remote/product_data_source.dart'
    as _i551;
import '../../data/repository/auth/auth_repository_impl.dart' as _i392;
import '../../data/repository/brand/brand_repository_impl.dart' as _i829;
import '../../data/repository/category/category_repository_impl.dart' as _i954;
import '../../data/repository/product/product_repository_impl.dart' as _i722;
import '../../domain/repositoy/auth/auth_repository.dart' as _i381;
import '../../domain/repositoy/brand/brand_repository.dart' as _i591;
import '../../domain/repositoy/category/category_repository.dart' as _i1033;
import '../../domain/repositoy/product/product_repository.dart' as _i232;
import '../../domain/use_case/auth/login_use_case.dart' as _i408;
import '../../domain/use_case/auth/register_use_case.dart' as _i1020;
import '../../domain/use_case/brand/brand_use_case.dart' as _i672;
import '../../domain/use_case/category/category_use_case.dart' as _i194;
import '../../domain/use_case/product/product_use_case.dart' as _i432;
import '../../features/ui/auth/register/cubit/register_view_model.dart'
    as _i873;
import '../../features/ui/auth/sign_in/cubit/sign_in_view_model.dart' as _i1054;
import '../../features/ui/pages/home/cubit/home_screen_view_model.dart'
    as _i603;
import '../../features/ui/pages/home/tabs/home_tab/cubit/home_tab_view_model.dart'
    as _i123;
import '../../features/ui/pages/home/tabs/products_tab/cubit/product_tab_view_model.dart'
    as _i268;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final getItModule = _$GetItModule();
    gh.factory<_i603.HomeScreenViewModel>(() => _i603.HomeScreenViewModel());
    gh.singleton<_i361.BaseOptions>(() => getItModule.baseOption);
    gh.singleton<_i528.PrettyDioLogger>(() => getItModule.prettyDioLogger);
    gh.singleton<_i394.ApiServices>(() => getItModule.apiServices);
    gh.factory<_i985.BrandRemoteDataSource>(
      () => _i575.BrandRemoteDataSourceImpl(gh<_i394.ApiServices>()),
    );
    gh.factory<_i551.ProductDataSource>(
      () => _i483.ProductDataSourceImpl(gh<_i394.ApiServices>()),
    );
    gh.singleton<_i361.Dio>(
      () => getItModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.factory<_i363.CategoryRemoteDataSource>(
      () => _i898.CategoryRemoteDataSourceImpl(gh<_i394.ApiServices>()),
    );
    gh.factory<_i591.BrandRepository>(
      () => _i829.BrandRepositoryImpl(gh<_i985.BrandRemoteDataSource>()),
    );
    gh.factory<_i817.AuthRemoteDataSource>(
      () => _i420.AuthRemoteDataSourceImpl(gh<_i394.ApiServices>()),
    );
    gh.factory<_i1033.CategoryRepository>(
      () => _i954.CategoryRepositoryImpl(gh<_i363.CategoryRemoteDataSource>()),
    );
    gh.factory<_i232.ProductRepository>(
      () => _i722.ProductRepositoryImpl(gh<_i551.ProductDataSource>()),
    );
    gh.factory<_i672.BrandUseCase>(
      () => _i672.BrandUseCase(gh<_i591.BrandRepository>()),
    );
    gh.factory<_i381.AuthRepository>(
      () => _i392.AuthRepositoryImpl(gh<_i817.AuthRemoteDataSource>()),
    );
    gh.factory<_i194.CategoryUseCase>(
      () => _i194.CategoryUseCase(gh<_i1033.CategoryRepository>()),
    );
    gh.factory<_i432.ProductUseCase>(
      () => _i432.ProductUseCase(gh<_i232.ProductRepository>()),
    );
    gh.factory<_i123.HomeTabViewModel>(
      () => _i123.HomeTabViewModel(
        gh<_i194.CategoryUseCase>(),
        gh<_i672.BrandUseCase>(),
      ),
    );
    gh.factory<_i408.LoginUseCase>(
      () => _i408.LoginUseCase(authRepository: gh<_i381.AuthRepository>()),
    );
    gh.factory<_i1020.RegisterUseCase>(
      () => _i1020.RegisterUseCase(authRepository: gh<_i381.AuthRepository>()),
    );
    gh.factory<_i268.ProductTabViewModel>(
      () => _i268.ProductTabViewModel(gh<_i432.ProductUseCase>()),
    );
    gh.factory<_i873.RegisterViewModel>(
      () => _i873.RegisterViewModel(gh<_i1020.RegisterUseCase>()),
    );
    gh.factory<_i1054.SignInViewModel>(
      () => _i1054.SignInViewModel(gh<_i408.LoginUseCase>()),
    );
    return this;
  }
}

class _$GetItModule extends _i814.GetItModule {}
