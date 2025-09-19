import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../utils/colors.dart';

class StackContainer extends StatelessWidget {
  final double width;
  final double height;
  final String imageUrl;
  final String name;
  final double? borderRadius;

  const StackContainer({
    super.key,
    required this.width,
    required this.height,
    required this.imageUrl,
    required this.name,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = (borderRadius ?? 0).r;

    return Container(
      width: width.w,
      height: height.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.goldColor), // Updated border color
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            CachedNetworkImage(
              imageUrl: imageUrl,
              width: width.w,
              height: height.h,
              fit: BoxFit.cover,
              placeholder:
                  (context, url) =>
                      const Center(child: CircularProgressIndicator()),
              errorWidget:
                  (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: height * 0.3,
                width: double.infinity,
                color: AppColors.darkblue.withOpacity(0.4),
                alignment: Alignment.center,
                child: Text(
                  name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
