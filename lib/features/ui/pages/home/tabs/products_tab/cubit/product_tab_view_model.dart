import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shopio_app/domain/use_case/product/product_use_case.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/products_tab/cubit/product_tab_states.dart';

import '../../../../../../../core/exceptions/app_exceptions.dart';
@injectable
class ProductTabViewModel extends Cubit<ProductTabStates>{
  final ProductUseCase _productUseCase;
  ProductTabViewModel(this._productUseCase):super(ProductLoadingState());
  Future<void> getAllProducts()async{
    try{
      emit(ProductLoadingState());
      var response = await _productUseCase.getAllProducts();
      emit(ProductSuccessState(productsList: response));
    }on AppExceptions catch(e){
      emit(ProductErrorState(errorMessage: e.message));
    }
  }
}