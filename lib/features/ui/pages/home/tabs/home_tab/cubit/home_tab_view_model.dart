import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/core/exceptions/app_exceptions.dart';
import 'package:shopio_app/domain/use_case/brand/brand_use_case.dart';
import 'package:shopio_app/domain/use_case/category/category_use_case.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/home_tab/cubit/home_tab_states.dart';

@injectable
class HomeTabViewModel extends Cubit<HomeTabStates>{
  final CategoryUseCase _categoryUseCase;
  final BrandUseCase _brandUseCase;
  HomeTabViewModel(this._categoryUseCase, this._brandUseCase):super(HomeTabInitialState());
  void getAllCategories() async {
    try{
      emit(CategoryLoadingState());
      var response = await _categoryUseCase.getAllCategories();
      emit(CategorySuccessState(categoryList: response));
    }on AppExceptions catch(e){
      emit(CategoryErrorState(errorMessage: e.message));
    }

  }

  Future<void> getAllBrands() async {
    try{
      emit(BrandLoadingState());
      var response = await _brandUseCase.getAllBrands();
      emit(BrandSuccessState(brandList: response));
    }on AppExceptions catch(e){
      emit(BrandErrorState(errorMessage: e.message));
    }

  }
}