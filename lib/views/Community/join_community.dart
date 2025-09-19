import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/Community/provider/community_provider.dart';
import 'community_detail.dart';

class JoinCommunityScreen extends StatelessWidget {
  const JoinCommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final provider = CommunityProvider();
        provider.fetchCommunityData();
        // provider.fetchCommunityCategories();
        return provider;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "Community",
            style: TextStyle(
              color: AppColors.lilacColor,
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
          ),
        ),
        body: Consumer<CommunityProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.errorMessage != null) {
              return Center(
                child: Text(
                  provider.errorMessage!,
                  style: TextStyle(color: AppColors.lilacColor),
                ),
              );
            }

            final communityItems =
                provider.communityListing?.data?.communities ?? [];

            return Padding(
              padding: EdgeInsets.all(8.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, top: 16.h),
                    child: Row(
                      children: [
                        // Text(
                        //   provider.currentCategoryName,
                        //   style: TextStyle(
                        //     fontSize: 16.sp,
                        //     fontWeight: FontWeight.bold,
                        //     color: AppColors.lilacColor,
                        //   ),
                        // ),
                        // Theme(
                        //   data: Theme.of(context).copyWith(
                        //     popupMenuTheme: const PopupMenuThemeData(
                        //       color: Colors.white,
                        //     ),
                        //   ),
                        //   child: PopupMenuButton<Map<String, dynamic>>(
                        //     onSelected: (value) {
                        //       provider.setSelectedCategory(value['id'], value['name']);
                        //       print('Selected category: ${value['name']}');
                        //       provider.fetchCommunityData();
                        //     },
                        //     itemBuilder: (context) => [
                        //       // Removed "All Categories" option
                        //       ...provider.categories.map(
                        //             (category) => PopupMenuItem<Map<String, dynamic>>(
                        //           value: {'id': category.id, 'name': category.name},
                        //           child: Text(
                        //             category.name ?? '',
                        //             style: const TextStyle(color: Color(0xffC8A2C8)),
                        //           ),
                        //         ),
                        //       ),
                        //     ],
                        //     icon: Icon(
                        //       Icons.keyboard_arrow_down,
                        //       color: AppColors.lilacColor,
                        //       size: 24.r,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Expanded(
                    child: ListView.builder(
                      itemCount: communityItems.length,
                      itemBuilder: (context, index) {
                        final item = communityItems[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 16.h),
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(
                                        () => CommunityDetailScreen(
                                          imageUrl: item.image ?? '',
                                          title: item.title ?? '',
                                          subTitle:
                                              item.adminName ??
                                              'Unknown Author',
                                          description: item.description ?? '',
                                        ),
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(2.w),
                                      decoration: BoxDecoration(
                                        color: AppColors.lilacColor,
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                        child: CachedNetworkImage(
                                          height: 180.h,
                                          width: 120.w,
                                          fit: BoxFit.cover,
                                          imageUrl: item.image ?? '',
                                          placeholder:
                                              (context, url) => SizedBox(
                                                height: 180.h,
                                                width: 120.w,
                                                child: const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                              ),
                                          errorWidget:
                                              (context, url, error) =>
                                                  const Icon(Icons.error),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  SizedBox(
                                    width: 120.w,
                                    child: Text(
                                      item.adminName ?? 'Unknown Author',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.lilacColor,
                                        fontStyle: FontStyle.italic,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title ?? '',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                        color: AppColors.lilacColor,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      item.description ?? '',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.lilacColor,
                                      ),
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
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
