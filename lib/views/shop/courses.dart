// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
// import 'package:wealthy_heels/views/shop/personal.dart';
// import '../../utils/colors.dart';
// import '../paypal_payment/PaypalPaymentScreen.dart';
// import 'controller/course_provider.dart';
// import 'course_detail/course_detail.dart';
//
// class CustomImageContainer extends StatelessWidget {
//   final double height;
//   final double width;
//   final String imageUrl;
//   final double borderRadius;
//
//   const CustomImageContainer({
//     Key? key,
//     required this.height,
//     required this.width,
//     required this.imageUrl,
//     required this.borderRadius,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: height.h,
//       width: width.w,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius.r),
//         border: Border.all(color: Colors.white, width: 2),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(borderRadius.r),
//         child: CachedNetworkImage(
//           imageUrl: imageUrl,
//           height: height.h,
//           width: width.w,
//           fit: BoxFit.cover,
//           placeholder: (context, url) => Container(
//             height: height.h,
//             width: width.w,
//             color: Colors.grey[200],
//             child: const Center(
//               child: CircularProgressIndicator(strokeWidth: 2),
//             ),
//           ),
//           errorWidget: (context, url, error) => Container(
//             height: height.h,
//             width: width.w,
//             color: Colors.grey[300],
//             child: Icon(
//               Icons.broken_image,
//               size: height * 0.4.r,
//               color: Colors.grey,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
// class CoursesScreen extends StatelessWidget {
//   CoursesScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) {
//         final provider = CourseProvider();
//         provider.fetchCourses();
//         provider.fetchCourseCategories();
//         return provider;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: AppColors.white,
//           title: Text("Course", style: TextStyle(color: AppColors.lilacColor, fontSize: 18.sp, fontWeight: FontWeight.bold),),
//           centerTitle: true,
//           leading: IconButton(
//             onPressed: () {
//               Get.back();
//             },
//             icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor,),
//           ),
//         ),
//         backgroundColor: AppColors.white,
//         body: Padding(
//           padding: EdgeInsets.all(12.w),
//           child: Consumer<CourseProvider>(
//             builder: (context, provider, child) {
//               if (provider.isLoading) {
//                 return const Center(child: CircularProgressIndicator());
//               }
//
//               if (provider.errorMessage != null) {
//                 return Center(child: Text(provider.errorMessage!));
//               }
//
//               final courses = provider.courseListing?.data?.courses ?? [];
//
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 16.w, top: 16.h),
//                     child: Row(
//                       children: [
//                         Text(
//                           provider.currentCategoryName,
//                           style: TextStyle(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.bold,
//                             color: AppColors.lilacColor,
//                           ),
//                         ),
//                         Theme(
//                           data: Theme.of(context).copyWith(
//                             popupMenuTheme: const PopupMenuThemeData(
//                               color: Colors.white,
//                             ),
//                           ),
//                           child: PopupMenuButton<Map<String, dynamic>>(
//                             onSelected: (value) {
//                               provider.setSelectedCategory(value['id'], value['name']);
//                               print('Selected category: ${value['name']}');
//                             },
//                             itemBuilder: (context) => [
//                               // Removed "All Categories" option
//                               ...provider.categories.map(
//                                     (category) => PopupMenuItem<Map<String, dynamic>>(
//                                   value: {'id': category.id, 'name': category.name},
//                                   child: Text(
//                                     category.name ?? '',
//                                     style: const TextStyle(color: Color(0xffC8A2C8)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                             icon: Icon(
//                               Icons.keyboard_arrow_down,
//                               color: AppColors.lilacColor,
//                               size: 24.r,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 10.h),
//                   Expanded(
//                     child: GridView.builder(
//                       itemCount: courses.length,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 10.w,
//                         mainAxisSpacing: 10.h,
//                         childAspectRatio: 0.77,
//                       ),
//                       itemBuilder: (context, index) {
//                         final course = courses[index];
//
//                         return Container(
//                           padding: EdgeInsets.all(8.w),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: AppColors.white,
//                             border: Border.all(
//                               color: AppColors.goldColor,
//                               width: 1,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.shade300,
//                                 blurRadius: 4.r,
//                                 offset: Offset(2.w, 2.h),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   Get.to(() => CourseDetailScreen(
//                                     imageUrl: course.image ?? '',
//                                     courseTitleName: course.title ?? '',
//                                     price: '\$${course.charges ?? 0}',
//                                     trainer: course.trainer ?? '',
//                                     desc: course.description ?? '',
//                                   ));
//                                 },
//                                 child: CustomImageContainer(
//                                   height: 106,
//                                   width: double.infinity,
//                                   imageUrl: course.image ?? '',
//                                   borderRadius: 10,
//                                 ),
//                               ),
//                               SizedBox(height: 8.h),
//                               Text(
//                                 course.trainer ?? '',
//                                 style: TextStyle(
//                                   fontSize: 16.sp,
//                                   color: AppColors.lilacColor,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 8.h),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     course.title != null && course.title!.length > 15
//                                         ? '${course.title!.substring(0, 10)}...'
//                                         : (course.title ?? ''),
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       color: AppColors.lilacColor,
//                                     ),
//                                   ),
//
//                                   Text(
//                                     course.location ?? '',
//                                     style: TextStyle(
//                                       fontSize: 12.sp,
//                                       color: AppColors.lilacColor,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 4.h),
//                               Row(
//                                 children: [
//                                   Text(
//                                     '\$${course.charges ?? 0}',
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       color: AppColors.lilacColor,
//                                     ),
//                                   ),
//                                   const Spacer(),
//                                   InkWell(
//                                     onTap: () {
//                                       Get.to(() => PaypalPaymentScreen(
//                                         itemName: course.title ?? '',
//                                         price: '\$${course.charges ?? 0}',
//                                         imageUrl: course.image ?? '',
//                                       ));
//                                     },
//                                     child: Container(
//                                       height: 28.h,
//                                       width: 91.w,
//                                       decoration: BoxDecoration(
//                                         color: AppColors.white,
//                                         border: Border.all(color: AppColors.goldColor),
//                                         borderRadius: BorderRadius.circular(8.r),
//                                       ),
//                                       child: Center(
//                                         child: Text(
//                                           "Join Now",
//                                           style: TextStyle(
//                                             color: AppColors.lilacColor,
//                                             fontSize: 14.sp,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
import 'package:wealthy_heels/views/shop/personal.dart';
import '../../utils/colors.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';
import 'controller/course_provider.dart';
import 'course_detail/course_detail.dart';

class CustomImageContainer extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final double borderRadius;

  const CustomImageContainer({
    Key? key,
    required this.height,
    required this.width,
    required this.imageUrl,
    required this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      width: width.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          height: height.h,
          width: width.w,
          fit: BoxFit.cover,
          placeholder:
              (context, url) => Container(
                height: height.h,
                width: width.w,
                color: Colors.grey[200],
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
          errorWidget:
              (context, url, error) => Container(
                height: height.h,
                width: width.w,
                color: Colors.grey[300],
                child: Icon(
                  Icons.broken_image,
                  size: height * 0.4.r,
                  color: Colors.grey,
                ),
              ),
        ),
      ),
    );
  }
}

class CoursesScreen extends StatelessWidget {
  CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final provider = CourseProvider();
        provider.fetchCourses();
        provider.fetchCourseCategories();
        return provider;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.white,
          title: Text(
            "Course",
            style: TextStyle(
              color: AppColors.lilacColor,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
          ),
        ),
        backgroundColor: AppColors.white,
        body: Padding(
          padding: EdgeInsets.all(12.w),
          child: Consumer<CourseProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (provider.errorMessage != null) {
                return Center(child: Text(provider.errorMessage!));
              }

              final courses = provider.courseListing?.data?.courses ?? [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, top: 16.h),
                    child: Row(
                      children: [
                        Text(
                          provider.currentCategoryName,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.lilacColor,
                          ),
                        ),
                        Theme(
                          data: Theme.of(context).copyWith(
                            popupMenuTheme: const PopupMenuThemeData(
                              color: Colors.white,
                            ),
                          ),
                          child: PopupMenuButton<Map<String, dynamic>>(
                            onSelected: (value) {
                              provider.setSelectedCategory(
                                value['id'],
                                value['name'],
                              );
                              print('Selected category: ${value['name']}');
                            },
                            itemBuilder:
                                (context) =>
                                    provider.categories
                                        .map(
                                          (category) => PopupMenuItem<
                                            Map<String, dynamic>
                                          >(
                                            value: {
                                              'id': category.id,
                                              'name': category.name,
                                            },
                                            child: Text(
                                              category.name ?? '',
                                              style: TextStyle(
                                                color: Color(0xffC8A2C8),
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                            icon: Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.lilacColor,
                              size: 24.r,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Expanded(
                    child: GridView.builder(
                      itemCount: courses.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10.w,
                        mainAxisSpacing: 10.h,
                        childAspectRatio: 0.67,
                      ),
                      itemBuilder: (context, index) {
                        final course = courses[index];

                        return Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColors.white,
                            border: Border.all(
                              color: AppColors.goldColor,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 4.r,
                                offset: Offset(2.w, 2.h),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.to(
                                    () => CourseDetailScreen(
                                      id: course.id.toString(),
                                      imageUrl: course.image ?? '',
                                      courseTitleName: course.title ?? '',
                                      price: '\$${course.charges ?? 0}',
                                      trainer: course.trainer ?? '',
                                      desc: course.description ?? '',
                                    ),
                                  );
                                },
                                child: CustomImageContainer(
                                  height: 106,
                                  width: double.infinity,
                                  imageUrl: course.image ?? '',
                                  borderRadius: 10,
                                ),
                              ),
                              SizedBox(height: 8.h),

                              //   Text(
                              //   course.title != null &&
                              //           course.title!.length > 15
                              //       ? '${course.title!.substring(0, 10)}...'
                              //       : (course.title ?? ''),
                              //   style: TextStyle(
                              //     fontSize: 15.sp,
                              //     color: AppColors.lilacColor,
                              //     fontWeight: FontWeight.bold,
                              //   ),
                              // ),
                              Text(
                                course.title ?? '',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  color: AppColors.lilacColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2, // or more if needed
                                overflow:
                                    TextOverflow
                                        .ellipsis, // adds "..." automatically if text overflows
                                softWrap:
                                    true, // allows wrapping into multiple lines
                              ),

                              SizedBox(height: 8.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    course.trainer ?? '',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: AppColors.lilacColor,
                                    ),
                                  ),
                                  Text(
                                    course.location ?? '',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColors.lilacColor,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  Text(
                                    '\$${course.charges ?? 0}',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.lilacColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      Get.to(
                                        () => PaypalPaymentScreen(
                                          type: 'course',
                                          id: course.id.toString(),
                                          itemName: course.title ?? '',
                                          price: '\$${course.charges ?? 0}',
                                          imageUrl: course.image ?? '',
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
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Join Now",
                                          style: TextStyle(
                                            // foreground: AppColors.lilacColor,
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
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
