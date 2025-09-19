import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/home_screen/home_screen.dart';
import '../Widgets/CustomButton.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';

class CommunityDetailScreen extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subTitle;
  final String description;

  const CommunityDetailScreen({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Get.off(() => HomeScreen()),
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColors.lilacColor,
                size: 20.w,
              ),
            ),
            title: Text(
              title,
              style: TextStyle(
                color: AppColors.lilacColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(3.w), // Thickness of the border
                    decoration: BoxDecoration(
                      color: AppColors.lilacColor, // Border color
                      borderRadius: BorderRadius.circular(
                        18.r,
                      ), // Slightly larger for outer container
                    ),
                    child: Container(
                      height: 210.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        image: DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lilacColor,
                              ),
                            ),
                          ),
                          // Text(
                          //   '\$0', // No price provided, using placeholder
                          //   style: TextStyle(
                          //     fontSize: 14.sp,
                          //     fontWeight: FontWeight.bold,
                          //     color: AppColors.borderColor,
                          //   ),
                          // ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        subTitle,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.lilacColor,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.lilacColor,
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
