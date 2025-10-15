// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/app_constant.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
// import 'package:wealthy_heels/views/paypal_payment/PaypalPaymentScreen.dart';
// import 'package:wealthy_heels/views/shop/controller/book_templates_provider.dart';

// class BookTemplates extends StatefulWidget {
//   const BookTemplates({super.key});

//   @override
//   State<BookTemplates> createState() => _BookTemplatesState();
// }

// class _BookTemplatesState extends State<BookTemplates> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<BookTemplateProvider>(
//         context,
//         listen: false,
//       ).fetchBookTemplates();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         elevation: 0,
//         centerTitle: true,
//         title: Text(
//           "Books Templates",
//           style: TextStyle(
//             color: AppColors.lilacColor,
//             fontWeight: FontWeight.bold,
//             fontSize: 18.sp,
//           ),
//         ),
//         leading: IconButton(
//           onPressed: () => Get.back(),
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//         ),
//       ),
//       body: SafeArea(
//         child: Consumer<BookTemplateProvider>(
//           builder: (context, provider, child) {
//             if (provider.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (provider.errorMessage != null) {
//               return Center(
//                 child: Text(
//                   provider.errorMessage!,
//                   style: TextStyle(
//                     color: AppColors.lilacColor,
//                     fontSize: 16.sp,
//                   ),
//                 ),
//               );
//             }

//             final books = provider.books;

//             if (books.isEmpty) {
//               return const Center(
//                 child: Text(
//                   "No Books Available",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xffC8A2C8),
//                   ),
//                 ),
//               );
//             }

//             // ✅ Wrapped with Expanded inside Column so grid gets full height
//             return Column(
//               children: [
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 16.w,
//                       vertical: 10.h,
//                     ),
//                     child: GridView.builder(
//                       // ✅ Ensure grid expands fully
//                       physics: const BouncingScrollPhysics(),
//                       itemCount: books.length,
//                       gridDelegate:
//                           const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 2,
//                             crossAxisSpacing: 10,
//                             mainAxisSpacing: 10,
//                             childAspectRatio: 0.7,
//                           ),
//                       itemBuilder: (context, index) {
//                         final book = books[index];

//                         return Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             border: Border.all(
//                               color: AppColors.goldColor,
//                               width: 0.75,
//                             ),
//                             color: AppColors.white,
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               SizedBox(height: 10.h),
//                               GestureDetector(
//                                 onTap: () {
//                                   Get.to(
//                                     () => BookDetailScreen(
//                                       id: book.id.toString(),
//                                       imageUrl: book.image ?? '',
//                                       itemName: book.title ?? '',
//                                       price:
//                                           '\$${(book.charges ?? 0).toStringAsFixed(2)}',
//                                       desc: book.description ?? '',
//                                     ),
//                                   );
//                                 },
//                                 child: Container(
//                                   width: 150.w,
//                                   height: 115.h,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     border: Border.all(
//                                       color: Colors.white,
//                                       width: 2,
//                                     ),
//                                   ),
//                                   child: ClipRRect(
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     child: CachedNetworkImage(
//                                       imageUrl: book.image ?? '',
//                                       fit: BoxFit.cover,
//                                       placeholder:
//                                           (context, url) => Container(
//                                             color: Colors.grey[200],
//                                             child: const Center(
//                                               child: CircularProgressIndicator(
//                                                 strokeWidth: 2,
//                                               ),
//                                             ),
//                                           ),
//                                       errorWidget:
//                                           (context, url, error) => Container(
//                                             color: Colors.grey[300],
//                                             child: Icon(
//                                               Icons.broken_image,
//                                               size: 50.r,
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(height: 10.h),
//                               Padding(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 8.w,
//                                   vertical: 6.h,
//                                 ),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       book.title ?? '',
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: TextStyle(
//                                         fontSize: 14.sp,
//                                         color: AppColors.lilacColor,
//                                       ),
//                                     ),
//                                     SizedBox(height: 4.h),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text(
//                                           '\$${(book.charges ?? 0).toStringAsFixed(2)}',
//                                           style: TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14.sp,
//                                             color: AppColors.lilacColor,
//                                           ),
//                                         ),
//                                         GestureDetector(
//                                           onTap: () {
//                                             // Get.to(
//                                             //   () => PaypalPaymentScreen(
//                                             //     imageUrl: book.image ?? '',
//                                             //     itemName: book.title ?? '',
//                                             //     price:
//                                             //         '\$${(book.charges ?? 0).toStringAsFixed(2)}',
//                                             //   ),
//                                             // );
//                                           },
//                                           child: Container(
//                                             height: 28.h,
//                                             width: 80.w,
//                                             decoration: BoxDecoration(
//                                               color: AppColors.white,
//                                               border: Border.all(
//                                                 color: AppColors.goldColor,
//                                               ),
//                                               borderRadius:
//                                                   BorderRadius.circular(8.r),
//                                             ),
//                                             child: Center(
//                                               child: Text(
//                                                 'Buy Now',
//                                                 style: TextStyle(
//                                                   color: AppColors.lilacColor,
//                                                   fontSize: 13.sp,
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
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
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<BookTemplateProvider>(
        context,
        listen: false,
      );
      await provider.fetchTemplatesCategories();
      await provider.fetchBookTemplates();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Books Templates",
          style: TextStyle(
            color: AppColors.lilacColor,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
      ),
      body: SafeArea(
        child: Consumer<BookTemplateProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading && provider.books.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage != null &&
                provider.books.isEmpty &&
                provider.categories.isEmpty) {
              return Center(
                child: Text(
                  provider.errorMessage!,
                  style: TextStyle(
                    color: AppColors.lilacColor,
                    fontSize: 16.sp,
                  ),
                ),
              );
            }

            final books = provider.books;
            final categories = provider.categories;

            return Column(
              children: [
                // 🔹 Category Row (same style as BooksResources)
                if (categories.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, top: 16.h),
                    child: Row(
                      children: [
                        Text(
                          provider.currentCategoryName ?? "All Categories",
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
                              debugPrint('Selected category: ${value['name']}');
                            },
                            itemBuilder:
                                (context) =>
                                    categories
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
                                              style: const TextStyle(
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

                // 🔹 Book Grid Section
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child:
                        provider.isLoading && books.isEmpty
                            ? const Center(child: CircularProgressIndicator())
                            : books.isEmpty
                            ? Center(
                              child: Text(
                                "No Books Available",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.lilacColor,
                                ),
                              ),
                            )
                            : GridView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: books.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    childAspectRatio: 0.7,
                                  ),
                              itemBuilder: (context, index) {
                                final book = books[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: AppColors.goldColor,
                                      width: 0.75,
                                    ),
                                    color: AppColors.white,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 10.h),
                                      GestureDetector(
                                        onTap: () {
                                          Get.to(
                                            () => BookDetailScreen(
                                              type: 'template',
                                              id: book.id.toString(),
                                              imageUrl: book.image ?? '',
                                              itemName: book.title ?? '',
                                              price:
                                                  '\$${(book.charges ?? 0).toStringAsFixed(2)}',
                                              desc: book.description ?? '',
                                            ),
                                          );
                                        },
                                        child: Container(
                                          width: 150.w,
                                          height: 115.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                            child: CachedNetworkImage(
                                              imageUrl: book.image ?? '',
                                              fit: BoxFit.cover,
                                              placeholder:
                                                  (context, url) => Container(
                                                    color: Colors.grey[200],
                                                    child: const Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                            strokeWidth: 2,
                                                          ),
                                                    ),
                                                  ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Container(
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
                                      SizedBox(height: 10.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 6.h,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              book.title ?? '',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                color: AppColors.lilacColor,
                                              ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  '\$${(book.charges ?? 0).toStringAsFixed(2)}',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14.sp,
                                                    color: AppColors.lilacColor,
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Get.to(
                                                      () => PaypalPaymentScreen(
                                                        type: 'template',
                                                        imageUrl:
                                                            book.image ?? '',
                                                        id: book.id.toString(),
                                                        itemName:
                                                            book.title ?? '',
                                                        price:
                                                            '\$${(book.charges ?? 0).toStringAsFixed(2)}',
                                                      ),
                                                    );
                                                  },
                                                  child: Container(
                                                    height: 28.h,
                                                    width: 80.w,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.white,
                                                      border: Border.all(
                                                        color:
                                                            AppColors.goldColor,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8.r,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'Buy Now',
                                                        style: TextStyle(
                                                          color:
                                                              AppColors
                                                                  .lilacColor,
                                                          fontSize: 13.sp,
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
                  ),
                ),
                SizedBox(height: 10.h),
              ],
            );
          },
        ),
      ),
    );
  }
}
