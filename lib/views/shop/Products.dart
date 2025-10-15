// import 'package:flutter/material.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
//
// import '../../utils/colors.dart';
// import '../book_detail/book_detail_screen.dart';
// import '../book_detail/controller/book_detail_provider.dart';
// import '../paypal_payment/PaypalPaymentScreen.dart';
//
// class BooksResources extends StatefulWidget {
//   const BooksResources({super.key});
//
//   @override
//   State<BooksResources> createState() => _BooksResourcesState();
// }
//
// class _BooksResourcesState extends State<BooksResources> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final provider = Provider.of<BookDetailProvider>(context, listen: false);
//       provider.fetchBookDetails(limit: 10);
//       provider.fetchBookCategories();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         title: Text("Product"),
//         centerTitle: true,
//         leading: IconButton(onPressed: () {
//           Get.back();
//         }, icon: Icon(Icons.arrow_back_ios)),
//
//       ),
//       backgroundColor: AppColors.white,
//       body: Consumer<BookDetailProvider>(
//         builder: (context, provider, child) {
//           if (provider.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (provider.categories.isEmpty) {
//             return const Text('No category found');
//           }
//
//           return Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(left: 16.w, top: 16.h),
//                 child: Row(
//                   children: [
//                     Text(
//                       provider.currentCategoryName,
//                       style: TextStyle(
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.lilacColor,
//                       ),
//                     ),
//                     Theme(
//                       data: Theme.of(context).copyWith(
//                         popupMenuTheme: const PopupMenuThemeData(
//                           color: Colors.white,
//                         ),
//                       ),
//                       child: PopupMenuButton<Map<String, dynamic>>(
//                         onSelected: (value) {
//                           provider.setSelectedCategory(
//                               value['id'], value['name']);
//                           print('Selected category: ${value['name']}');
//                         },
//                         itemBuilder: (context) =>
//                         [
//                           // Removed "All Categories" option
//                           ...provider.categories.map(
//                                 (category) =>
//                                 PopupMenuItem<Map<String, dynamic>>(
//                                   value: {
//                                     'id': category.id,
//                                     'name': category.name
//                                   },
//                                   child: Text(
//                                     category.name ?? '',
//                                     style: const TextStyle(
//                                         color: Color(0xffC8A2C8)),
//                                   ),
//                                 ),
//                           ),
//                         ],
//                         icon: Icon(
//                           Icons.keyboard_arrow_down,
//                           color: AppColors.lilacColor,
//                           size: 24.r,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10.h),
//               Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16.w),
//                   child: (provider.bookListing?.data?.books?.isEmpty ?? true)
//                       ? Center(
//                     child: Text(
//                       'No Books Available',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.lilacColor,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   )
//
//                       : GridView.builder(
//                     itemCount: provider.bookListing?.data?.books?.length,
//                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 10,
//                       mainAxisSpacing: 10,
//                       childAspectRatio: 0.77,
//                     ),
//                     itemBuilder: (context, index) {
//                       final book = provider.bookListing?.data?.books?[index];
//                       return Container(
//                         width: 144.w,
//                         height: 220.h,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12.r),
//                           border: Border.all(
//                             color: AppColors.goldColor,
//                             width: 1,
//                           ),
//                           color: AppColors.white,
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             SizedBox(height: 10.h),
//                             GestureDetector(
//                               onTap: () {
//                                 Get.to(() =>
//                                     BookDetailScreen(
//                                       imageUrl: book?.image ?? '',
//                                       itemName: book?.title ?? '',
//                                       price: '\$${book?.charges ?? 0}',
//                                       desc: book?.description ?? '',
//                                     ));
//                               },
//                               child: Container(
//                                 width: 150.w,
//                                 height: 130.h,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10.r),
//                                   border: Border.all(
//                                       color: Colors.white, width: 2),
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10.r),
//                                   child: CachedNetworkImage(
//                                     imageUrl: book?.image ?? '',
//                                     width: 150.w,
//                                     height: 130.h,
//                                     fit: BoxFit.cover,
//                                     placeholder: (context, url) =>
//                                         Container(
//                                           width: 150.w,
//                                           height: 130.h,
//                                           color: Colors.grey[200],
//                                           child: const Center(
//                                             child: CircularProgressIndicator(
//                                                 strokeWidth: 2),
//                                           ),
//                                         ),
//                                     errorWidget: (context, url, error) =>
//                                         Container(
//                                           width: 150.w,
//                                           height: 130.h,
//                                           color: Colors.grey[300],
//                                           child: Icon(
//                                             Icons.broken_image,
//                                             size: 50.r,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             SizedBox(height: 15.h,),
//
//                             Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 8.w, vertical: 6.h),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     book?.title != null &&
//                                         book!.title!.length > 15
//                                         ? '${book!.title!.substring(0, 20)}...'
//                                         : (book?.title ?? ''),
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       color: AppColors.lilacColor,
//                                     ),
//                                   ),
//
//                                   Row(
//                                     children: [
//                                       Text(
//                                         '\$${book?.charges ?? 0}',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 14.sp,
//                                           color: AppColors.lilacColor,
//                                         ),
//                                       ),
//                                       SizedBox(width: 20.w),
//                                       GestureDetector(
//                                         onTap: () {
//                                           Get.to(() =>
//                                               PaypalPaymentScreen(
//                                                 imageUrl: book?.image ?? '',
//                                                 itemName: book?.title ?? '',
//                                                 price: '\$${book?.charges ??
//                                                     0}',
//                                               ));
//                                         },
//                                         child: Container(
//                                           height: 28.h,
//                                           width: 91.w,
//                                           decoration: BoxDecoration(
//                                             color: AppColors.white,
//                                             border: Border.all(
//                                                 color: AppColors.goldColor),
//                                             borderRadius: BorderRadius.circular(
//                                                 8.r),
//                                           ),
//                                           child: Center(
//                                             child: Text(
//                                               'Buy Now',
//                                               style: TextStyle(
//                                                 color: AppColors.lilacColor,
//                                                 fontSize: 14.sp,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10.h),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

// yai code responsive ke error day raha
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/images.dart';
import 'package:wealthy_heels/views/widgets/custom_image.dart';

import '../../utils/colors.dart';
import '../book_detail/book_detail_screen.dart';
import '../book_detail/controller/book_detail_provider.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';

class BooksResources extends StatefulWidget {
  const BooksResources({super.key});

  @override
  State<BooksResources> createState() => _BooksResourcesState();
}

class _BooksResourcesState extends State<BooksResources> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<BookDetailProvider>(context, listen: false);
      provider.setSelectedCategory(null, "All Categories"); // Default
      provider.fetchBookCategories();
      provider.fetchBookDetails(limit: 10); // Consistent limit
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          "Books & Resources",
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
      body: Consumer<BookDetailProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text(provider.errorMessage!));
          } else if (provider.categories.isEmpty) {
            return const Center(child: Text('No categories found'));
          }

          return Column(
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
                                      (category) =>
                                          PopupMenuItem<Map<String, dynamic>>(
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
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child:
                      provider.bookListing?.data?.books == null ||
                              provider.bookListing!.data!.books!.isEmpty
                          ? Center(
                            child: Text(
                              'No Books Available',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lilacColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )
                          : GridView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemCount:
                                provider.bookListing!.data!.books!.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 0.77,
                                ),
                            itemBuilder: (context, index) {
                              final book =
                                  provider.bookListing!.data!.books![index];
                              return Container(
                                width: 144.w,
                                height: 220.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppColors.goldColor,
                                    width: .75,
                                  ),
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
                                            type: 'book',
                                            id: book.id.toString(),
                                            imageUrl: book.image ?? '',
                                            itemName: book.title ?? '',
                                            price: '\$${book.charges ?? 0}',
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
                                            width: 150.w,
                                            height: 130.h,
                                            fit: BoxFit.cover,
                                            placeholder:
                                                (context, url) => Container(
                                                  width: 150.w,
                                                  height: 130.h,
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

                                          Row(
                                            children: [
                                              Text(
                                                '\$${book.charges ?? 0}',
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
                                                      type: 'book',
                                                      id: book.id.toString(),
                                                      imageUrl:
                                                          book.image ?? '',
                                                      itemName:
                                                          book.title ?? '',
                                                      price:
                                                          '\$${book.charges ?? 0}',
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  height: 28.h,
                                                  width: 91.w,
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
                ),
              ),
              SizedBox(height: 10.h),
            ],
          );
        },
      ),
    );
  }
}
