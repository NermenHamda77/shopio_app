import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';
import '../../widgets/main_loading_widget.dart';

class ProductSlider extends StatefulWidget {
  final List<String> items;
  const ProductSlider({super.key, required this.items});

  @override
  State<ProductSlider> createState() => _ProductSliderState();
}

class _ProductSliderState extends State<ProductSlider> {

  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.bottomCenter,
      children: [
        CarouselSlider.builder(
          itemCount: widget.items.length,
          itemBuilder: (context, index, realIndex) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child:  CachedNetworkImage(
                width: double.infinity,
                fit: BoxFit.fill,
                imageUrl: widget.items[index] ,         /*'https://picsum.photos/400/300'*/
                placeholder: (context, url) => MainLoadingWidget(),
                errorWidget: (context, url, error) =>
                    Icon(Icons.error,
                        color: AppColors.primaryDarkColor
                    ),
              ),
            );
          },
          options: CarouselOptions(
            height: 280.h,
            autoPlay: true,
            autoPlayCurve: Curves.easeInOut,
            initialPage: 0,

            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),
        Positioned(
            bottom: 20.h,
            child: Row(
              children: List.generate(
                  widget.items.length,
                  ((index) {
                    return AnimatedContainer(

                      duration: Duration(milliseconds: 200),
                      width: currentIndex == index
                          ? 20.w
                          : 8.w,
                      height: 8.h,
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      decoration: BoxDecoration(
                          color: currentIndex == index
                              ? AppColors.primaryColor
                              : AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(8.r)
                      ),

                    );
                  })
              ),
            )
        ),
      ],
    );
  }
}
