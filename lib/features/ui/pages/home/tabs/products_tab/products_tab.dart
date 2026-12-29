import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/core/di/di.dart';
import 'package:shopio_app/core/utils/app_routes.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/products_tab/cubit/product_tab_states.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/products_tab/cubit/product_tab_view_model.dart';
import 'package:shopio_app/features/ui/widgets/product_item_widget.dart';
import 'package:shopio_app/features/widgets/main_error_widget.dart';
import 'package:shopio_app/features/widgets/main_loading_widget.dart';

class ProductsTab extends StatefulWidget {
  ProductsTab({super.key});

  @override
  State<ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<ProductsTab> {
  ProductTabViewModel viewModel = getIt<ProductTabViewModel>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getAllProducts();
  }
  @override
  Widget build(BuildContext context) {
    return
      BlocBuilder<ProductTabViewModel,ProductTabStates>(
        bloc: viewModel,
        builder: (BuildContext context, state) {
          if(state is ProductErrorState){
            return MainErrorWidget(
                errorMessage: state.errorMessage,
                title: "Try Again",
                onPressed: (){
                  viewModel.getAllProducts();
                }
            );
          }else if(state is ProductSuccessState){
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w , vertical: 10.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20.w,
                          crossAxisSpacing: 20.h,
                          mainAxisExtent: 237.h,
                        ),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: (){
                              Navigator.of(context).pushNamed(AppRoutes.productDetailsRoute,
                              arguments: state.productsList![index]);
                            },
                              child: ProductItemWidget(product: state.productsList![index],));
                        },
                        itemCount: state.productsList!.length,
                      ),
                    ),

                  ],
                ),
              ),
            );
          }else{
            return MainLoadingWidget();
          }

        },

      );
  }
}
