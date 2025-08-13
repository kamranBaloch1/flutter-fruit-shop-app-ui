import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fruit_shop_ui/data/data.dart';
import 'package:fruit_shop_ui/utils/colors.dart';
import 'package:fruit_shop_ui/utils/utils.dart';

class ProductWidget extends StatelessWidget {
  final Product product;
  const ProductWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: product.color,
      child: Stack(
        children: [
          // image of product
          Align(
            alignment: Alignment.topCenter,
            child: Transform.rotate(
              angle: 2.05 * pi,
              child: Image.asset(
                product.image,
                height: 80.h,
              ),
            ),
          ),

          // heart icon
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              height: 30.h,
              width: 30.w,
              margin:  EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: boxShadow,
              ),
              child: Icon(
                FontAwesomeIcons.solidHeart,
                color:
                    product.isSelected == true ? kPrimaryColor : Colors.black38,
                size: 15.sp,
              ),
            ),
          ),

          // product details
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 100.h,
              padding:  EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  // product based box shadow
                  BoxShadow(
                    color: product.color.withOpacity(0.5),
                    blurRadius: 2,
                    spreadRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style:  TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                   SizedBox(height: 5.h),
                  priceWidget(product.price),
                   SizedBox(height: 10.h),
                  Row(
                    children:  [
                      Text("See More"),
                      SizedBox(width: 10.w),
                      Icon(
                        FontAwesomeIcons.arrowTrendUp,
                        color: kPrimaryColor,
                        size: 18.sp,
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
