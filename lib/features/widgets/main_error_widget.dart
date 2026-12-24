import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shopio_app/core/utils/app_colors.dart';
import 'package:shopio_app/core/utils/app_styles.dart';
import 'package:shopio_app/features/widgets/custom_elevated_button.dart';

class MainErrorWidget extends StatelessWidget {
  final String errorMessage;
  final String title;
  final VoidCallback onPressed;
  const MainErrorWidget({
    super.key,
    required this.errorMessage,
    required this.title,
    required this.onPressed

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(errorMessage , style: AppStyles.regular14PrimaryDark,),
        CustomElevatedButton(
            title: Text(title , style: AppStyles.regular18White,),
            onPressed: onPressed,
            backgroundColor: AppColors.primaryColor
        ),
      ],
    );
  }
}
