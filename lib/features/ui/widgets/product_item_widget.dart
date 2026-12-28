import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/core/utils/app_assets.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/domain/entities/product/product.dart';

import '../../widgets/main_loading_widget.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;
  const ProductItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 2.r, color: AppColors.strokeTextColor),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.directional(
                    topStart: Radius.circular(16.r),
                    topEnd: Radius.circular(16.r),
                ),
                child: CachedNetworkImage(
                  height: 135.h,
                  width: double.infinity,
                  fit: BoxFit.fill,
                  imageUrl: product.imageCover ?? "" ,         /*'https://picsum.photos/400/300'*/
                  placeholder: (context, url) => MainLoadingWidget(),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error,
                          color: AppColors.primaryDarkColor
                      ),
                ),
              ),
              Positioned(
                right: 8.w,
                top: 8.h,
                child: CircleAvatar(
                  backgroundColor: AppColors.whiteColor,
                  radius: 20.r,
                  child: Center(
                    child: IconButton(
                        onPressed: (){
                          //todo: add to fav
                        },
                        icon: Image.asset(
                          AppAssets.favoriteSelectedIcon ,
                        ),
                      iconSize: 30.r,
                      padding: EdgeInsets.zero,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              )
              
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeText(
                  product.title ?? "",
                  style: AppStyles.regular14PrimaryDark,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: true,
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AutoSizeText(
                      "EGP ${product.price ?? ""}",
                      maxLines: 1,
                      style: AppStyles.regular14PrimaryDark,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AutoSizeText(
                      "EGP ${product.price!*1.5}",
                      maxLines: 1,
                      style: AppStyles.regular11Discount.copyWith(
                        decoration: TextDecoration.lineThrough,
                        decorationColor: AppColors.discountTextColor
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                Row(
                  children: [
                    AutoSizeText(
                      "Review (${product.ratingsAverage})",
                      style: AppStyles.regular12PrimaryDark,
                      maxLines: 1,
                    ),
                    SizedBox(width: 5.w,),
                    Image.asset(
                      AppAssets.starFullIcon,
                      width: 30.w,
                      height: 30.h,
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {},
                      splashColor: AppColors.transparentColor,
                      child: Icon(
                        Icons.add_circle,
                        color: AppColors.primaryColor,
                        size: 32.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
