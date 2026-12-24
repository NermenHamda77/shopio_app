import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopio_app/features/ui/widgets/product_item_widget.dart';

class ProductsTab extends StatelessWidget {
  const ProductsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w , vertical: 10.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Expanded(
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  mainAxisSpacing: 20.w,
                  crossAxisSpacing: 20.h,
                  mainAxisExtent: 237.h,
                ),
                itemBuilder: (context, index) {
                  return ProductItemWidget();
                },
              itemCount: 20,
            ),
          )

        ],
            ),
      );
  }
}
