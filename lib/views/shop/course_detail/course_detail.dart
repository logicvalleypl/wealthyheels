import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/views/home_screen/home_screen.dart';
import '../../../utils/colors.dart';
import '../../Widgets/CustomButton.dart';
import '../../paypal_payment/PaypalPaymentScreen.dart';

class CourseDetailScreen extends StatelessWidget {
  final String imageUrl;
  final String courseTitleName;
  final String id;
  final String price;
  final String trainer;
  final String desc;

  const CourseDetailScreen({
    super.key,
    required this.imageUrl,
    required this.courseTitleName,
    required this.price,
    required this.trainer,
    required this.id,
    required this.desc,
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
              onPressed: () => Get.off(() => const HomeScreen()),
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColors.lilacColor,
                size: 20.w,
              ),
            ),
            title: Text(
              courseTitleName,
              style: TextStyle(
                color: AppColors.lilacColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: EdgeInsets.all(16.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 210.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.lilacColor, width: 2),
                      image: DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16.h,
                  ), // Adjusted from width to height for vertical spacing
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              courseTitleName,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lilacColor,
                              ),
                            ),
                          ),
                          Text(
                            price,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.lilacColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        trainer,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.lilacColor,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        desc,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.lilacColor,
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(height: 40.h),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: CustomButton(
                      name: 'Buy Now',
                      onTap: () {
                        Get.to(
                          () => PaypalPaymentScreen(
                            id: id,
                            type: "course",
                            imageUrl: imageUrl,
                            itemName: courseTitleName,
                            price: price,
                          ),
                        );
                      },
                      height: 40.h,
                      width: 110.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
