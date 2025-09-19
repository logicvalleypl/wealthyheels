import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/colors.dart';

class CustomButton extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  final double borderRadius;
  final double height;
  final double width;
  final TextStyle? textStyle;
  final double? fontSize;
  final bool isLoading;

  const CustomButton({
    Key? key,
    required this.name,
    required this.onTap,
    this.borderRadius = 8.0,
    required this.height,
    required this.width,
    this.textStyle,
    this.fontSize,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lilacColor, // ✅ Fixed background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            side: const BorderSide(color: AppColors.goldColor, width: 1.0),
          ),
          elevation: 0,
        ),
        onPressed: isLoading ? null : onTap,
        child:
            isLoading
                ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFFFF7782),
                    ),
                  ),
                )
                : Text(
                  name,
                  style:
                      textStyle ??
                      TextStyle(
                        fontSize: fontSize ?? 12.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // ✅ Fixed text color
                      ),
                ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../utils/colors.dart';

// class CustomButton extends StatelessWidget {
//   final String name;
//   final VoidCallback onTap;
//   final double borderRadius;
//   final double? height;
//   final double? width;
//   final TextStyle? textStyle;
//   final double? fontSize;
//   final bool isLoading;

//   const CustomButton({
//     Key? key,
//     required this.name,
//     required this.onTap,
//     this.borderRadius = 8.0,
//     this.height,
//     this.width,
//     this.textStyle,
//     this.fontSize,
//     this.isLoading = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return ConstrainedBox(
//       constraints: BoxConstraints(
//         minWidth: 100.w, // ✅ ensures text like "Buy Now" always fits
//         maxWidth: width != null ? width!.w : 0.8.sw,
//       ),
//       child: SizedBox(
//         height: height != null ? height!.h : 45.h,
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppColors.lilacColor,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(borderRadius.r),
//               side: const BorderSide(color: AppColors.goldColor, width: 1.0),
//             ),
//             padding: EdgeInsets.symmetric(
//               horizontal: 12.w,
//             ), // ✅ responsive padding
//             elevation: 0,
//           ),
//           onPressed: isLoading ? null : onTap,
//           child:
//               isLoading
//                   ? SizedBox(
//                     width: 20.w,
//                     height: 20.w,
//                     child: const CircularProgressIndicator(
//                       strokeWidth: 2,
//                       valueColor: AlwaysStoppedAnimation<Color>(
//                         Color(0xFFFF7782),
//                       ),
//                     ),
//                   )
//                   : FittedBox(
//                     // ✅ makes text shrink if space is small
//                     fit: BoxFit.scaleDown,
//                     child: Text(
//                       name,
//                       style:
//                           textStyle ??
//                           TextStyle(
//                             fontSize: fontSize ?? 14.sp,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                     ),
//                   ),
//         ),
//       ),
//     );
//   }
// }
