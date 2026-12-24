import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/domain/entities/category_brand/response/category_or_brand.dart';
import 'package:shopio_app/features/widgets/main_loading_widget.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class CategoryBrandItem extends StatelessWidget {
  final CategoryOrBrand _categoryOrBrand;
  const CategoryBrandItem({super.key, required this._categoryOrBrand});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      children: [
        Expanded(
          flex: 8,
          child: CachedNetworkImage(
            height: 20.h,
            width: double.infinity,
            fit: BoxFit.fill,
            imageUrl: _categoryOrBrand.image ?? ""  /*"https://via.placeholder.com/200x150"*/,
            imageBuilder: (context, imageProvider) {
              return CircleAvatar(
                radius: 20,
                child: Image(image: imageProvider , fit: BoxFit.cover,)
              );
            },
            placeholder: (context, url) => MainLoadingWidget(),
            errorWidget: (context, url, error) => Icon(Icons.error , color: AppColors.primaryDarkColor),
          ),
        ),
        Expanded(
          flex: 6,
            child: Text(
              _categoryOrBrand.name ?? "",
              style: AppStyles.regular14PrimaryDark,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              textAlign: TextAlign.center,
              textWidthBasis: TextWidthBasis.longestLine,
            ))
      ],
    );
  }
}
