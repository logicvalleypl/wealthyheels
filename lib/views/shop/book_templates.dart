import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
import 'package:wealthy_heels/views/paypal_payment/PaypalPaymentScreen.dart';
import 'package:wealthy_heels/views/shop/controller/book_templates_provider.dart';

class BookTemplates extends StatefulWidget {
  const BookTemplates({super.key});

  @override
  State<BookTemplates> createState() => _BookTemplatesState();
}

class _BookTemplatesState extends State<BookTemplates> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookProvider>(context, listen: false).fetchBookTemplates();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          "Books Templates",
          style: TextStyle(
            color: AppColors.lilacColor,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
      ),
      backgroundColor: AppColors.white,
      body: Consumer<BookProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Text(
                provider.errorMessage!,
                style: TextStyle(color: AppColors.lilacColor, fontSize: 16.sp),
              ),
            );
          }

          final books = provider.bookResponse?.data.books ?? [];

          if (books.isEmpty) {
            return const Center(
              child: Text(
                "No Books Available",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffC8A2C8),
                ),
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: books.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.77,
              ),
              itemBuilder: (context, index) {
                final book = books[index];
                return Container(
                  width: 144.w,
                  height: 220.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.goldColor, width: 0.75),
                    color: AppColors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),
                      GestureDetector(
                        onTap: () {
                          Get.to(
                            () => BookDetailScreen(
                              imageUrl: book.image,
                              itemName: book.title,
                              price: '\$${book.charges}',
                              desc: book.description,
                            ),
                          );
                        },
                        child: Container(
                          width: 150.w,
                          height: 115.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10.r),
                            child: CachedNetworkImage(
                              imageUrl: book.image,
                              width: 150.w,
                              height: 130.h,
                              fit: BoxFit.cover,
                              placeholder:
                                  (context, url) => Container(
                                    width: 150.w,
                                    height: 130.h,
                                    color: Colors.grey[200],
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                              errorWidget:
                                  (context, url, error) => Container(
                                    width: 150.w,
                                    height: 130.h,
                                    color: Colors.grey[300],
                                    child: Icon(
                                      Icons.broken_image,
                                      size: 50.r,
                                      color: Colors.grey,
                                    ),
                                  ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 6.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.lilacColor,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  '\$${book.charges}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                    color: AppColors.lilacColor,
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(
                                      () => PaypalPaymentScreen(
                                        imageUrl: book.image,
                                        itemName: book.title,
                                        price: '\$${book.charges}',
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 28.h,
                                    width: 91.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      border: Border.all(
                                        color: AppColors.goldColor,
                                      ),
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Buy Now',
                                        style: TextStyle(
                                          color: AppColors.lilacColor,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
