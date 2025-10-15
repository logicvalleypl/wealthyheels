import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import '../../utils/colors.dart';
import '../Widgets/CustomButton.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';

class PersonalScreen extends StatelessWidget {
  PersonalScreen({super.key});

  final List<String> headings = [
    "Contents",
    "Chapter 01 : Introduction",
    "Topic 01 : Introduction to personal Development",
    "Topic 02 : Detail analytics of personality",
    "Contents",
    "Chapter 02 : Personal Development",
    "Topic 01 : Introduction to personal Development",
    "Topic 02 : Detail analytics of personality",
  ];

  @override
  Widget build(BuildContext context) {
    const String price = '\$60';
    const String imageUrl =
        'https://media.licdn.com/dms/image/v2/D4D12AQHSr3Q9yvwm1A/article-cover_image-shrink_600_2000/article-cover_image-shrink_600_2000/0/1721182024691?e=2147483647&v=beta&t=fu5Z4RCJhzfJ-BMb3uwSdYpoyNA1sQx6hWgNNQQjGKY';
    const String itemName = 'Personal Development';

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
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () {
                Get.back();
              },
              color: AppColors.lilacColor,
            ),
            title: Text(
              "Personal Development",
              style: TextStyle(fontSize: 16.sp, color: AppColors.lilacColor),
            ),
            centerTitle: true,
            actions: [],
          ),
          body: Padding(
            padding: EdgeInsets.all(16.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: CachedNetworkImage(
                      width: double.infinity,
                      height: 105.h,
                      fit: BoxFit.cover,
                      imageUrl: imageUrl,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  ListView.builder(
                    itemCount: headings.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = headings[index];
                      late double fontSize;
                      late FontWeight fontWeight;

                      if (item.startsWith("Contents")) {
                        fontSize = 16.sp;
                        fontWeight = FontWeight.bold;
                      } else if (item.startsWith("Chapter")) {
                        fontSize = 14.sp;
                        fontWeight = FontWeight.w600;
                      } else {
                        fontSize = 12.sp;
                        fontWeight = FontWeight.normal;
                      }

                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 6.h),
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: fontWeight,
                            color: AppColors.lilacColor,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.only(left: 190.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Price    :     $price",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.lilacColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 30.h),
                        Row(
                          children: [
                            SizedBox(width: 30.w),
                            CustomButton(
                              name: 'Buy Now',
                              onTap: () {
                                // Navigator.of(context).push(
                                //   MaterialPageRoute(
                                //     builder:
                                //         (context) => PaypalPaymentScreen(
                                          
                                //           imageUrl: imageUrl,
                                //           itemName: itemName,
                                //           price: price,
                                //           selectedTimes: const [],
                                //         ),
                                //   ),
                               //);
                              },
                              height: 40.h,
                              width: 120.w,
                            ),
                          ],
                        ),
                      ],
                    ),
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
