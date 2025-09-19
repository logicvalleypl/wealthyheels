// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:wealthy_heels/views/shop/Products.dart';
// import '../../utils/colors.dart';
// import 'courses.dart';
//
// class ShopTabbar extends StatefulWidget {
//   final int initialTabIndex;
//
//   const ShopTabbar({super.key, this.initialTabIndex = 0}); // default to Products
//
//   @override
//   State<ShopTabbar> createState() => _ShopTabbarState();
// }
//
// class _ShopTabbarState extends State<ShopTabbar> {
//   late int _currentIndex;
//   late PageController _pageController;
//
//   final List<Widget> _tabs = [
//     ProductsScreen(),
//     CoursesScreen(),
//   ];
//   final List<String> _tabLabels = [
//     'Products',
//     'Courses',
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _currentIndex = widget.initialTabIndex;
//     _pageController = PageController(initialPage: _currentIndex);
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//           onPressed: () {
//             Get.back();
//           },
//         ),
//         title: Text(
//           "SHOP",
//           style: TextStyle(fontSize: 16.sp, color: AppColors.lilacColor, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 20.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: List.generate(_tabLabels.length, (index) {
//               bool isSelected = _currentIndex == index;
//               return Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 9.w),
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       _currentIndex = index;
//                       _pageController.jumpToPage(index);
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 55.w, vertical: 20.h),
//                     decoration: BoxDecoration(
//                       color: isSelected ? AppColors.lilacColor : Colors.white,
//                       borderRadius: BorderRadius.circular(12.r),
//                       border: Border.all(
//                         color: AppColors.goldColor,
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Text(
//                       _tabLabels[index],
//                       style: TextStyle(
//                         color: isSelected ? AppColors.white : AppColors.lilacColor,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ),
//           SizedBox(height: 20.h),
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               onPageChanged: (index) {
//                 setState(() {
//                   _currentIndex = index;
//                 });
//               },
//               children: _tabs,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
