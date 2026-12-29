import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import 'package:shopio_app/core/utils/app_assets.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/domain/entities/product/product.dart';
import 'package:shopio_app/features/ui/widgets/product_slider.dart';
import 'package:shopio_app/features/widgets/custom_elevated_button.dart';

import '../../widgets/rating_stars.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final List<String> images = [
    AppAssets.adsFirstImg,
    AppAssets.adsSecondImg,
    AppAssets.adsThirdImg,
    AppAssets.adsSecondImg,
  ];
  int productCount = 0;
  int productTotalPrice = 0;

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(
        title: AutoSizeText(
          args.title ?? "",
          style: AppStyles.medium20PrimaryDark,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        foregroundColor: AppColors.primaryDarkColor,
        actions: [
          IconButton(onPressed: () {}, icon: Image.asset(AppAssets.searchIcon)),
          IconButton(onPressed: () {}, icon: Image.asset(AppAssets.cartIcon)),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 10.h),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            bottom: 50.w
        )
        ,
        child: Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductSlider(items: args.images ?? []),
              SizedBox(height: 16.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      args.title ?? "",
                      style: AppStyles.medium18PrimaryDark,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  Flexible(
                    child: Text(
                      "EGP ${args.price ?? 0}",
                      style: AppStyles.medium18PrimaryDark,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RatingStars(rating: args.ratingsAverage ?? 0, size: 24.sp),
                  SizedBox(width: 5.w),
                  AutoSizeText(
                    " ${args.ratingsAverage} ( ${args.ratingsQuantity})",
                    style: AppStyles.medium14PrimaryDark,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.transparentColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.strokeLightColor,
                        width: 1,
                      ),
                    ),
                    child: AutoSizeText(
                      " ${args.sold}\t Sold",
                      style: AppStyles.medium14PrimaryDark,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  SizedBox(width: 16.w),

                  Spacer(),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.transparentColor,
                      borderRadius: BorderRadius.circular(30.r),
                      border: Border.all(
                        color: AppColors.strokeLightColor,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              if (productCount != 0) {
                                productCount--;
                                productTotalPrice -= args.price!;
                              }
                            });
                          },
                          icon: Icon(
                            Icons.remove_circle_outline_rounded,
                            color: AppColors.primaryDarkColor,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        AutoSizeText(
                          "$productCount",
                          style: AppStyles.medium18PrimaryDark,
                        ),
                        SizedBox(width: 4.w),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              if (productCount < args.quantity!) {
                                productCount++;
                                productTotalPrice += args.price!;
                              }
                            });
                          },
                          icon: Icon(
                            Icons.add_circle_outline_rounded,
                            color: AppColors.primaryDarkColor,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              AutoSizeText("Description", style: AppStyles.medium18PrimaryDark),
              SizedBox(height: 8.h),

              ReadMoreText(
                "${args.description}\t",
                style: AppStyles.regular14BlueLight,
                trimMode: TrimMode.Line,
                trimLines: 2,
                colorClickableText: AppColors.primaryColor,
                trimCollapsedText: 'Show more',
                trimExpandedText: 'Show less',
                moreStyle: AppStyles.regular14PrimaryDark,
              ),

              //SizedBox(height: 150.h,),
              Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AutoSizeText(
                        "Total price",
                        style: AppStyles.medium18PrimaryDark.copyWith(
                          color: AppColors.blueLightColor,
                        ),
                      ),
                      SizedBox(height: 12.h),

                      AutoSizeText(
                        "EGP $productTotalPrice",
                        style: AppStyles.medium18PrimaryDark,
                      ),
                    ],
                  ),
                  SizedBox(width: 30.w),
                  CustomElevatedButton(
                    title: Row(
                      children: [
                        Image.asset(AppAssets.cartAddIcon),
                        SizedBox(width: 16.w),

                        AutoSizeText(
                          "Add to cart",
                          style: AppStyles.medium20PrimaryDark.copyWith(
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ],
                    ),
                    onPressed: () {},
                    backgroundColor: AppColors.primaryColor,
                    radius: 20,
                    padding: EdgeInsets.symmetric(
                      horizontal: 38.w,
                      vertical: 18.h,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
