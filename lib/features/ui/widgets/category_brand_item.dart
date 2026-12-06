import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

class CategoryBrandItem extends StatelessWidget {
  const CategoryBrandItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      children: [
        Expanded(
          flex: 8,
          child: CachedNetworkImage(
            height: 10.h,
            width: double.infinity,
            fit: BoxFit.cover,
            imageUrl: "https://via.placeholder.com/200x150",
            imageBuilder: (context, imageProvider) {
              return CircleAvatar(
                backgroundImage: imageProvider,
              );
            },
            placeholder: (context, url) => CircularProgressIndicator(
              color: AppColors.primaryColor,
            ),
            errorWidget: (context, url, error) => Icon(Icons.error , color: AppColors.primaryDarkColor),
          ),
        ),
        Expanded(
          flex: 6,
            child: Text(
              "Women's fashion",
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
