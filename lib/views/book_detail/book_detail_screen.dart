import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/views/paypal_payment/PaypalPaymentScreen.dart';

import '../../utils/colors.dart';
import '../Widgets/CustomButton.dart';
import '../home_screen/home_screen.dart';
import 'controller/book_detail_provider.dart';

class BookDetailScreen extends StatefulWidget {
  final String imageUrl;
  final String itemName;
  final String price;
  final String type;
  final String id;
  final String desc;

  const BookDetailScreen({
    super.key,
    required this.imageUrl,
    required this.id,
    required this.type,
    required this.itemName,
    required this.price,
    required this.desc,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookDetailProvider>(
        context,
        listen: false,
      ).fetchBookDetails(limit: 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          // onPressed: () => Get.off(() => const HomeScreen()),
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColors.lilacColor,
            // size: 20.w,
            size: screenWidth * 0.05,
          ),
        ),

        //   title: Text(
        //     widget.itemName,
        //     style: TextStyle(
        //       color: AppColors.lilacColor,
        //       fontSize: 16.sp,
        //       fontWeight: FontWeight.w600,
        //     ),
        //   ),
        //   centerTitle: true,
        // ),
        title: Text(
          widget.itemName,
          style: TextStyle(
            color: AppColors.lilacColor,
            fontSize: screenWidth * 0.045,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        // padding: EdgeInsets.all(16.w),
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with loading and error handling
              // Container(
              //   height: 210.w,
              //   width: 346.h,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(16.r),
              //     border: Border.all(color: AppColors.goldColor, width: 2),
              //   ),
              //   child: ClipRRect(
              //     borderRadius: BorderRadius.circular(14.r),
              //     child: CachedNetworkImage(
              //       imageUrl: widget.imageUrl,
              //       fit: BoxFit.cover,
              //       placeholder: (context, url) => Center(
              //         child: CircularProgressIndicator(strokeWidth: 2),
              //       ),
              //       errorWidget: (context, url, error) => Container(
              //         color: Colors.grey[300],
              //         child: Icon(Icons.broken_image,
              //             color: Colors.grey, size: 50.r),
              //       ),
              //     ),
              //   ),
              // ),

              // Image with correct sizing and full visibility
              Container(
                // width: 346.w,
                // height: 210.h,
                width: screenWidth * 0.9,
                height: screenHeight * 0.25,

                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(16.r),
                  borderRadius: BorderRadius.circular(screenWidth * 0.04),
                  border: Border.all(color: AppColors.lilacColor, width: 3),
                ),
                child: ClipRRect(
                  // borderRadius: BorderRadius.circular(14.r),
                  borderRadius: BorderRadius.circular(screenWidth * 0.035),
                  child: CachedNetworkImage(
                    imageUrl: widget.imageUrl,
                    fit: BoxFit.fill, // <— stretches image to fill container
                    placeholder:
                        (context, url) => Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    errorWidget:
                        (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                            // size: 50.r,
                            size: screenWidth * 0.12,
                          ),
                        ),
                  ),
                ),
              ),

              // SizedBox(height: 20.h),
              SizedBox(height: screenHeight * 0.025),

              // Title and Price Row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.itemName,
                      style: TextStyle(
                        // fontSize: 14.sp,
                        fontSize: screenWidth * 0.038,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lilacColor,
                      ),
                    ),
                  ),
                  Text(
                    widget.price,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lilacColor,
                    ),
                  ),
                ],
              ),

              // SizedBox(height: 10.h),
              SizedBox(height: screenHeight * 0.015),

              // Description
              Text(
                widget.desc,
                style: TextStyle(fontSize: 14.sp, color: AppColors.black),
              ),

              // SizedBox(height: 40.h),
              SizedBox(height: screenHeight * 0.05),

              // Buy Now Button
              // Align(
              //   alignment: Alignment.bottomRight,
              //   child: CustomButton(
              //     name: 'Buy Now',
              //     textStyle: TextStyle(color: AppColors.white),
              //     onTap: () {
              //       Get.to(
              //         () => PaypalPaymentScreen(
              //           imageUrl: widget.imageUrl,
              //           itemName: widget.itemName,
              //           price: widget.price,
              //         ),
              //       );
              //     },
              //     // height: 40.h,
              //     // width: 110.w,
              //     height: screenHeight * 0.05,
              //     width: screenWidth * 0.3,
              //   ),
              // ),
              Align(
                alignment: Alignment.bottomRight,
                child: CustomButton(
                  name: 'Buy Now',
                  textStyle: TextStyle(
                    color: AppColors.white,
                    fontSize:
                        screenWidth < 350
                            ? screenWidth *
                                0.032 // smaller on tiny devices
                            : screenWidth * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                  onTap: () {
                    Get.to(
                      () => PaypalPaymentScreen(
                        type: widget.type,
                        id: widget.id,
                        imageUrl: widget.imageUrl,
                        itemName: widget.itemName,
                        price: widget.price,
                      ),
                    );
                  },
                  height: screenHeight * 0.05,
                  width:
                      screenWidth *
                      0.35, // ✅ slightly wider for smaller devices
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
