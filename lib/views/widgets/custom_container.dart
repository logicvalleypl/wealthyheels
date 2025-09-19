import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/colors.dart';

class CustomContainer extends StatelessWidget {
  final double height;
  final double width;
  final Color? borderColor;
  final double? borderRadius;
  final Widget? child;

  const CustomContainer({
    super.key,
    required this.height,
    required this.width,
    this.borderColor,
    this.borderRadius,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = (borderRadius ?? 20).r;

    return Container(
      height: height.h,
      width: width.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: borderColor ?? AppColors.goldColor,
          width: 1.w,
        ),
      ),
      child: child,
    );
  }
}
