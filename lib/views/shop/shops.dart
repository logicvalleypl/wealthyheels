import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/shop/controller/shop_provider.dart';
import '../book_detail/book_detail_screen.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<ShopProvider>(context, listen: false);
      provider.fetchShopDetails(limit: 100); // Fetch shop items
      provider.fetchShopCategories(); // Fetch shop categories
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          "Shop",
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
      body: Consumer<ShopProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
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
                      provider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : provider.errorMessage != null
                          ? Center(child: Text(provider.errorMessage!))
                          : provider.shopListing?.data?.shops == null ||
                              provider.shopListing!.data!.shops!.isEmpty
                          ? const Center(
                            child: Text('No items available for this category'),
                          )
                          : GridView.builder(
                            itemCount:
                                provider.shopListing!.data!.shops!.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 0.77,
                                ),
                            itemBuilder: (context, index) {
                              final shop =
                                  provider.shopListing!.data!.shops![index];
                              return Container(
                                width: 144.w,
                                height: 220.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppColors.goldColor,
                                    width: 1,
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
                                            type: 'shop',
                                            id: shop.id.toString(),
                                            imageUrl: shop.image ?? '',
                                            itemName: shop.title ?? '',
                                            price: '\$${shop.charges ?? 0}',
                                            desc: shop.description ?? '',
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
                                          child: SizedBox(
                                            width: 150,
                                            height: 130,
                                            child: CachedNetworkImage(
                                              imageUrl: shop.image ?? '',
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
                                                          size: 50,
                                                          color: Colors.grey,
                                                        ),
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
                                            (shop.title?.length ?? 0) > 15
                                                ? '${shop.title!.substring(0, 15)}...'
                                                : shop.title ?? '',
                                            style: TextStyle(
                                              color: AppColors.lilacColor,
                                              fontSize: 14.sp,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),

                                          SizedBox(height: 6.h),
                                          Row(
                                            children: [
                                              Text(
                                                '\$${shop.charges ?? 0}',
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
                                                      type: 'shop',
                                                      id: shop.id.toString(),
                                                      imageUrl:
                                                          shop.image ?? '',
                                                      itemName:
                                                          shop.title ?? '',
                                                      price:
                                                          '\$${shop.charges ?? 0}',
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
