import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';

class CustomAppBarBadge extends StatelessWidget {
  final int count;
  const CustomAppBarBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Badge(
      backgroundColor: AppColors.greenColor,
      label: Text("$count" , style: TextStyle(
        color: AppColors.whiteColor
      ),),
      child: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: Image.asset(
          AppAssets.cartIcon ,
          color: AppColors.primaryColor,
          width: 30.w,
          height: 33.h,
        ),
      ),
    );
  }
}
