import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/core/di/di.dart';
import 'package:shopio_app/core/utils/app_assets.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/home_tab/cubit/home_tab_states.dart';
import 'package:shopio_app/features/ui/pages/home/tabs/home_tab/cubit/home_tab_view_model.dart';
import 'package:shopio_app/features/ui/widgets/category_brand_item.dart';
import 'package:shopio_app/features/widgets/main_error_widget.dart';
import 'package:shopio_app/features/widgets/main_loading_widget.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}


class _HomeTabState extends State<HomeTab> {
  HomeTabViewModel viewModel = getIt<HomeTabViewModel>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getAllCategories();
    viewModel.getAllBrands();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w , vertical: 10.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAnnouncement(images: [
              AppAssets.adsFirstImg,
              AppAssets.adsSecondImg,
              AppAssets.adsThirdImg
            ]),
            _lineBreak(name: "Categories"),
            BlocBuilder<HomeTabViewModel,HomeTabStates>(
             bloc: viewModel,
              buildWhen: (previous, current) {
                return current is CategorySuccessState ||
                    current is CategoryErrorState ||
                    current is CategoryLoadingState;
              },
             builder: (context, state) {
               if(state is CategoryErrorState){
                 return MainErrorWidget(
                   errorMessage: state.errorMessage,
                   onPressed: (){
                     viewModel.getAllCategories();
                   },
                   title: "Try Again",
                 );
               }else if(state is CategorySuccessState){
                 return _buildCategoryOrBrandsSec(dataList: state.categoryList ?? []);
               }else{
                 return MainLoadingWidget();
               }

           },),
            _lineBreak(name: "Brands"),
            BlocBuilder<HomeTabViewModel,HomeTabStates>(
              bloc: viewModel,
              buildWhen: (previous, current) {
                return current is BrandLoadingState ||
                    current is BrandSuccessState ||
                    current is BrandErrorState;
              },
              builder: (context, state) {
                if(state is BrandErrorState){
                  return MainErrorWidget(
                      errorMessage: state.errorMessage,
                    onPressed: (){
                        viewModel.getAllBrands();
                    },
                    title: "Try Again",
                  );
                }else if(state is BrandSuccessState){
                  return _buildCategoryOrBrandsSec(dataList: state.brandList ?? []);
                }else{
                  return MainLoadingWidget();
                }

              },),





          ],
        ),
      ),
    );
  }

  ImageSlideshow _buildAnnouncement({required List<String> images}){
    return ImageSlideshow(
      width: double.infinity,
        height: 200.h,
        indicatorColor: AppColors.primaryColor,
        indicatorBackgroundColor: AppColors.whiteColor,
        indicatorBottomPadding: 8.h,
        indicatorRadius: 5.r,
        autoPlayInterval: 5000,
        isLoop: true,
        indicatorPadding: 8.w,
        initialPage: 0,

        children: images.map((imageUrl){
          return Image.asset(imageUrl , fit: BoxFit.fill,);
        }).toList()
    );
  }

  Widget _lineBreak({required String name}){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name , style: AppStyles.medium18PrimaryDark,),
          TextButton(
              onPressed: (){
                //todo: navigate to all (brands / categories)
              },
              child: Text("View All" , style: AppStyles.regular12PrimaryDark,)
          ),
        ],
      ),
    );
  }

  SizedBox _buildCategoryOrBrandsSec({required List<CategoryOrBrand> dataList}){
    return SizedBox(
      width: double.infinity,
      height: 250.h,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dataList.length,

        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
        ),
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return CategoryBrandItem(categoryOrBrand: dataList[index],);
        },
      ),
    );
  }
}
