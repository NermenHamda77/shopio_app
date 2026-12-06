import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/core/di/di.dart';
import 'package:shopio_app/core/utils/app_assets.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/features/ui/pages/home/cubit/home_screen_state.dart';
import 'package:shopio_app/features/ui/pages/home/cubit/home_screen_view_model.dart';

import '../../../widgets/custom_app_bar_badge.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  HomeScreenViewModel viewModel = getIt<HomeScreenViewModel>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeScreenViewModel, HomeScreenState>(
      bloc: viewModel,
      builder: (context, state) {
        return Scaffold(
          appBar: _buildAppBar(viewModel.selectedIndex),
          body: viewModel.bodyList[viewModel.selectedIndex],
          bottomNavigationBar: ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topRight: Radius.circular(16.r),
              topLeft: Radius.circular(16.r),
            ),
            child:
            Theme(
              data: Theme.of(context).copyWith(
                  canvasColor: AppColors.primaryColor,
              ),
              child: BottomNavigationBar(
                  elevation: 0,
                 // backgroundColor: AppColors.transparentColor,
                  onTap: viewModel.bottomNavOnTab,
                  currentIndex: viewModel.selectedIndex,
                  type: BottomNavigationBarType.fixed,
                  iconSize: 24.sp,
                  items: [
                    _buildBottomNavigationBarItem(
                        isSelected: viewModel.selectedIndex == 0,
                        selectedIcon: AppAssets.homeSelectedIcon,
                        unselectedIcon: AppAssets.homeUnselectedIcon
                    ),
                    _buildBottomNavigationBarItem(
                        isSelected: viewModel.selectedIndex == 1,
                        selectedIcon: AppAssets.productsSelectedIcon,
                        unselectedIcon: AppAssets.productsUnselectedIcon
                    ),
                    _buildBottomNavigationBarItem(
                        isSelected: viewModel.selectedIndex == 2,
                        selectedIcon: AppAssets.favoriteSelectedIcon,
                        unselectedIcon: AppAssets.favoriteUnselectedIcon
                    ),
                    _buildBottomNavigationBarItem(
                        isSelected: viewModel.selectedIndex == 3,
                        selectedIcon: AppAssets.userSelectedIcon,
                        unselectedIcon: AppAssets.userUnselectedIcon
                    ),


                  ]
              ),
            ),
          ),
        );
      },
    );
  }
  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required bool isSelected,
    required String selectedIcon ,
    required String unselectedIcon
}){
    return BottomNavigationBarItem(
      backgroundColor: AppColors.primaryColor,
      icon: CircleAvatar(
        foregroundColor: isSelected
            ? AppColors.primaryColor
            : AppColors.whiteColor,
        backgroundColor: isSelected
            ? AppColors.whiteColor
            : AppColors.transparentColor,
        radius: 25.r,
        child: Image.asset(isSelected ? selectedIcon : unselectedIcon),
      ),
      label: ""
    );
  }

  PreferredSizeWidget _buildAppBar(int index){
    return AppBar(
      elevation: 0,
      surfaceTintColor: AppColors.transparentColor,
      toolbarHeight: index != 3 ? 130.h : 70.h,
      leadingWidth: double.infinity,
      leading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w , vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.shopioLogoImg , color: AppColors.primaryColor,height: 50.h,width: 100.w,),
            Visibility(
              visible: index != 3,
              child: Expanded(
                child: Row(
                  children: [
                    Expanded(
                        //flex: 7,
                        child: TextField(
                          onTap: (){},
                          cursorColor: AppColors.primaryColor,
                          style: TextStyle(),
                          decoration: InputDecoration(
                            border: _buildCustomBorder(),
                            enabledBorder: _buildCustomBorder(),
                            focusedBorder: _buildCustomBorder(),
                            errorBorder: _buildCustomBorder(),
                            prefixIcon: Image.asset(
                              AppAssets.searchIcon,
                              color: AppColors.primaryColor,
                              width: 24.w,
                              height: 24.h,
                            ),
                            contentPadding: EdgeInsets.all( 16.h),
                            hintStyle: AppStyles.light14PrimaryDarkLight,
                            hintText: "what do you search for?"

                          ),

                    ),
                    ),
                   const CustomAppBarBadge(count: 5,),


                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder _buildCustomBorder(){
    return OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.primaryColor , width: 2.w),
      borderRadius: BorderRadius.circular(25.r)
    );
  }
}
