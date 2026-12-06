import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/core/utils/app_assets.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/features/ui/widgets/category_brand_item.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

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
            _buildCategoryOrBrandsSec(categoryBrandItem: CategoryBrandItem()),
            _lineBreak(name: "Brands"),
            _buildCategoryOrBrandsSec(categoryBrandItem: CategoryBrandItem()),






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

  SizedBox _buildCategoryOrBrandsSec({required CategoryBrandItem categoryBrandItem}){
    return SizedBox(
      width: double.infinity,
      height: 250.h,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 20,

        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
        ),
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return categoryBrandItem;
        },
      ),
    );
  }
}
