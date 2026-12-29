import 'package:flutter/material.dart';
import 'package:shopio_app/core/utils/app_colors.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    final safeRating = rating.clamp(0.0, 5.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        IconData icon;

        if (index < safeRating.floor()) {
          icon = Icons.star;
        } else if (index < safeRating) {
          icon = Icons.star_half;
        } else {
          icon = Icons.star_border;
        }

        return Icon(
          icon,
          color: AppColors.yellowColor,
          size: size,
        );
      }),
    );
  }
}